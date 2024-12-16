From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: missing lib
Date: Mon, 16 Dec 2024 16:37:17 +0000
Message-ID: <365587.c2546108985@nixpkgs.nixlore.dev>
In-Reply-To: <365587@nixpkgs.nixlore.dev>
References: <365587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365587#issuecomment-2546108985
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That my script to test auth on VMware VSphere & VM :

`nix-shell -p python3Packages.pyvmomi python3Packages.requests`
```
#!/usr/bin/env python3

from pyVim import connect
from pyVmomi import vmodl, vim
import ssl
import requests
from urllib3.exceptions import InsecureRequestWarning
from pathlib import Path
import sys

# ============ EDIT VARIABLES HERE ============
host = "IP"
username = "administrator@vsphere.local"
password = "YOUR_PASSWORD"
os_user = "root"
os_pass = "nixos"
vm_uuid = "50112d39-e47a-471b-4750-8218f606e3b7"
filename = "/tmp/nix.template"
# ==========================================

# Construct credentials dictionary
credentials = {
    "vs-test": {
        "host": host,
        "username": username,
        "password": password
    }
}

def create_ssl_context():
    """Create a secure SSL context with modern protocols."""
    context = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    context.check_hostname = False
    context.verify_mode = ssl.CERT_NONE
    return context

def connect_vsphere(credentials: dict) -> connect.SmartConnect:
    """Establish a secure connection with vSphere."""
    try:
        service_instance = connect.SmartConnect(
            host=credentials["host"],
            user=credentials["username"],
            pwd=credentials["password"],
            port=443,
            sslContext=create_ssl_context(),
        )
        return service_instance
    except Exception as e:
        print(f"Error connecting to vSphere: {e}")
        sys.exit(1)

def upload_file_to_vm(vm, creds, local_file: Path, remote_path: str, content):
    """Upload a file to a VM."""
    try:
        with open(local_file, "rb") as file:
            content_bytes = file.read()
            file_size = len(content_bytes)

            file_attribute = vim.vm.guest.FileManager.FileAttributes()
            url = content.guestOperationsManager.fileManager.InitiateFileTransferToGuest(
                vm,
                creds,
                remote_path,
                file_attribute,
                file_size,
                True
            )

            with requests.put(url, data=content_bytes, verify=False) as response:
                response.raise_for_status()
            return True
    except Exception as e:
        print(f"Error during file transfer: {e}")
        return False

def main():
    # Disable SSL warnings
    requests.packages.urllib3.disable_warnings(InsecureRequestWarning)

    local_file = Path(filename)
    if not local_file.exists():
        print(f"Error: File {local_file} does not exist")
        sys.exit(1)

    # Connect to vSphere
    service_instance = connect_vsphere(credentials["vs-test"])
    print("Connected to vSphere")

    # Retrieve content and VM
    content = service_instance.RetrieveContent()
    vm = content.searchIndex.FindByUuid(None, vm_uuid, True, True)
    if not vm:
        print("VM not found")
        sys.exit(1)

    # Prepare VM credentials
    vm_creds = vim.vm.guest.NamePasswordAuthentication(
        username=os_user,
        password=os_pass
    )

    # Check VM
    print(f"VM power state: {vm.runtime.powerState}")
    print(f"VM tools status: {vm.guest.toolsStatus}")
    print(f"VM tools running: {vm.guest.toolsRunningStatus}")

    # Upload file
    remote_path = f"/tmp/{local_file.name}"
    print(f"Attempting to connect to {vm.name}")
    print(f"Copying {local_file} to {remote_path}")

    if upload_file_to_vm(vm, vm_creds, local_file, remote_path, content):
        print("Transfer successful")
    else:
        print("Transfer failed")

    connect.Disconnect(service_instance)

if __name__ == "__main__":
    main()
```
Issue is connected to VSphere not to the VM :
```
Connected to vSphere
Attempting to connect to TEST-NIXOS01
Copying /tmp/nix.template to /tmp/nix.template
VM power state: poweredOn
VM tools status: toolsOk
VM tools running: guestToolsRunning
Error during file transfer: (vmodl.fault.SystemError) {
   dynamicType = <unset>,
   dynamicProperty = (vmodl.DynamicProperty) [],
   msg = 'A general system error occurred: vix error codes = (1, 2).\n',
   faultCause = <unset>,
   faultMessage = (vmodl.LocalizableMessage) [],
   reason = 'vix error codes = (1, 2).\n'
}
Transfer failed
```
You can see on this log :

`cat /var/log/vmware-vmsvc-root.log`
```
[2024-12-09T14:12:24.671Z] [ warning] [VCGA] [615] System PAM libraries are unusable: libpam.so.0: cannot open shared object file: No such file or directory
```
Also other point have check pam is not linked on vmtoolsd is dynamically loaded.
