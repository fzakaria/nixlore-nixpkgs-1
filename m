From: "tscherf" <tscherf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Error: vfkit exited unexpectedly with exit code 1" with latest Podman 5.1.0 on macOS
Date: Tue, 04 Jun 2024 08:42:20 +0000
Message-ID: <317145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317145
X-GitHub-Login: tscherf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`podman machine start`

results in the following error:

`Error: vfkit exited unexpectedly with exit code 1
`
### Steps To Reproduce
Steps to reproduce the behavior:
1. install Podman from podman.io
2. `podman machine init`
3. `podman machine start`

### Expected behavior
Machine starts up without error

### Additional context
```
❯ sw_vers
ProductName:            macOS
ProductVersion:         14.5
BuildVersion:           23F79

❯ podman info
OS: darwin/arm64
provider: applehv
version: 5.1.0

Cannot connect to Podman. Please verify your connection to the Linux system using `podman system connection list`, or try `podman machine init` and `podman machine start` to manage a new Linux VM
Error: unable to connect to Podman socket: failed to connect: dial tcp 127.0.0.1:61253: connect: connection refused

```

```
❯ podman machine start --log-level debug
INFO[0000] podman filtering at log level debug
DEBU[0000] Using Podman machine with `applehv` virtualization provider
DEBU[0000] socket length for /Users/tscherf/.config/containers/podman/machine/applehv is 56
DEBU[0000] socket length for /Users/tscherf/.local/share/containers/podman/machine/applehv is 61
DEBU[0000] socket length for /Users/tscherf/.local/share/containers/podman/machine/applehv/cache is 67
DEBU[0000] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman is 55
DEBU[0000] socket length for /Users/tscherf/.config/containers/podman/machine/applehv/podman-machine-default.json is 84
Starting machine "podman-machine-default"
DEBU[0000] socket length for /Users/tscherf/.config/containers/podman/machine/applehv is 56
DEBU[0000] socket length for /Users/tscherf/.local/share/containers/podman/machine/applehv is 61
DEBU[0000] socket length for /Users/tscherf/.local/share/containers/podman/machine/applehv/cache is 67
DEBU[0000] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman is 55
DEBU[0000] socket length for /Users/tscherf/.config/containers/podman/machine/applehv/podman-machine-default.json is 84
DEBU[0000] connection refused: http://localhost:61272/vm/state
DEBU[0000] writing configuration file "/Users/tscherf/.config/containers/podman/machine/applehv/podman-machine-default.json"
DEBU[0000] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/gvproxy.pid is 67
DEBU[0000] socket length for /Users/tscherf/.config/containers/podman/machine/applehv is 56
DEBU[0000] socket length for /Users/tscherf/.local/share/containers/podman/machine/applehv is 61
DEBU[0000] socket length for /Users/tscherf/.local/share/containers/podman/machine/applehv/cache is 67
DEBU[0000] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman is 55
DEBU[0000] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-api.sock is 87
DEBU[0000] socket length for /Users/tscherf/.local/share/containers/podman/machine/podman.sock is 65
DEBU[0000] {true 1500 map[forward-dest:[/run/user/501/podman/podman.sock] forward-identity:[/Users/tscherf/.local/share/containers/podman/machine/machine] forward-sock:[/var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-api.sock] forward-user:[core]] [] map[] /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/gvproxy.log /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/gvproxy.pid 61253}
DEBU[0000] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-gvproxy.sock is 91
DEBU[0000] gvproxy command-line: /opt/podman/bin/gvproxy -debug -mtu 1500 -ssh-port 61253 -listen-vfkit unixgram:///var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-gvproxy.sock -forward-dest /run/user/501/podman/podman.sock -forward-user core -forward-identity /Users/tscherf/.local/share/containers/podman/machine/machine -forward-sock /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-api.sock -pid-file /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/gvproxy.pid -log-file /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/gvproxy.log
DEBU[0000] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-gvproxy.sock is 91
DEBU[0000] checking that "gvproxy" socket is ready
DEBU[0001] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default.log is 82
DEBU[0001] socket length for /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default.sock is 83
DEBU[0001] helper binary path is: /opt/podman/bin/vfkit
DEBU[0001] socket length for /Users/tscherf/.local/share/containers/podman/machine/applehv/podman-machine-default-ignition.sock is 98
DEBU[0001] first boot detected
DEBU[0001] serving ignition file over /Users/tscherf/.local/share/containers/podman/machine/applehv/podman-machine-default-ignition.sock
DEBU[0001] listening for ready on: /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default.sock
DEBU[0001] socket length for /Users/tscherf/.config/containers/podman/machine/applehv/podman-machine-default.ign is 83
DEBU[0001] reading ignition file: /Users/tscherf/.config/containers/podman/machine/applehv/podman-machine-default.ign
DEBU[0001] waiting for ready notification
DEBU[0001] helper command-line: [/opt/podman/bin/vfkit --cpus 6 --memory 2048 --bootloader efi,variable-store=/Users/tscherf/.local/share/containers/podman/machine/applehv/efi-bl-podman-machine-default,create --device virtio-blk,path=/Users/tscherf/.local/share/containers/podman/machine/applehv/podman-machine-default-arm64.raw --device virtio-rng --device virtio-serial,logFilePath=/var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default.log --device virtio-vsock,port=1025,socketURL=/var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default.sock,listen --device rosetta,mountTag=rosetta,install --device virtio-net,unixSocketPath=/var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-gvproxy.sock,mac=5a:94:ef:e4:0c:ee --device virtio-fs,sharedDir=/Users,mountTag=a2a0ee2c717462feb1de2f5afd59de5fd2d8 --device virtio-fs,sharedDir=/private,mountTag=71708eb255bc230cd7c91dd26f7667a7b938 --device virtio-fs,sharedDir=/var/folders,mountTag=a0bb3a2c8b0b02ba5958b0576f0d6530e104 --restful-uri tcp://localhost:61272 --device virtio-gpu,width=800,height=600 --device virtio-input,pointing --device virtio-input,keyboard --gui --device virtio-vsock,port=1024,socketURL=/Users/tscherf/.local/share/containers/podman/machine/applehv/podman-machine-default-ignition.sock,listen]
DEBU[0001] ignition socket device: /Users/tscherf/.local/share/containers/podman/machine/applehv/podman-machine-default-ignition.sock
INFO[0000] &{6 2048    {[efi variable-store=/Users/tscherf/.local/share/containers/podman/machine/applehv/efi-bl-podman-machine-default create] true}  [virtio-blk,path=/Users/tscherf/.local/share/containers/podman/machine/applehv/podman-machine-default-arm64.raw virtio-rng virtio-serial,logFilePath=/var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default.log virtio-vsock,port=1025,socketURL=/var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default.sock,listen rosetta,mountTag=rosetta,install virtio-net,unixSocketPath=/var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-gvproxy.sock,mac=5a:94:ef:e4:0c:ee virtio-fs,sharedDir=/Users,mountTag=a2a0ee2c717462feb1de2f5afd59de5fd2d8 virtio-fs,sharedDir=/private,mountTag=71708eb255bc230cd7c91dd26f7667a7b938 virtio-fs,sharedDir=/var/folders,mountTag=a0bb3a2c8b0b02ba5958b0576f0d6530e104 virtio-gpu,width=800,height=600 virtio-input,pointing virtio-input,keyboard virtio-vsock,port=1024,socketURL=/Users/tscherf/.local/share/containers/podman/machine/applehv/podman-machine-default-ignition.sock,listen] tcp://localhost:61272  true}
INFO[0000] boot parameters: &{EFIVariableStorePath:/Users/tscherf/.local/share/containers/podman/machine/applehv/efi-bl-podman-machine-default CreateVariableStore:true}
INFO[0000]
INFO[0000] virtual machine parameters:
INFO[0000]      vCPUs: 6
INFO[0000]      memory: 2048 MiB
INFO[0000]
INFO[0000] Adding virtio-blk device (imagePath: /Users/tscherf/.local/share/containers/podman/machine/applehv/podman-machine-default-arm64.raw)
INFO[0000] Adding virtio-rng device
INFO[0000] Adding virtio-serial device (logFile: /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default.log)
INFO[0000] Adding virtio-vsock device
INFO[0000] Adding virtio-fs device
INFO[0000] Adding virtio-net device (nat: false macAddress: [5a:94:ef:e4:0c:ee])
INFO[0000] Using unix socket /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-gvproxy.sock
INFO[0000] local: /Users/tscherf/Library/Application Support/vfkit/net-84054-1609754543.sock remote: /var/folders/wn/j0vg41g174g6s7tmtr2chw2c0000gn/T/podman/podman-machine-default-gvproxy.sock
INFO[0000] Adding virtio-fs device
INFO[0000] Adding virtio-fs device
INFO[0000] Adding virtio-fs device
INFO[0000] Adding virtio-gpu device
INFO[0000] Adding virtio-input pointing device
INFO[0000] Adding virtio-input keyboard device
[GIN-debug] [WARNING] Creating an Engine instance with the Logger and Recovery middleware already attached.

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:   export GIN_MODE=release
 - using code:  gin.SetMode(gin.ReleaseMode)

[GIN-debug] GET    /vm/state                 --> github.com/crc-org/vfkit/pkg/rest.VirtualMachineStateHandler.GetVMState-fm (3 handlers)
[GIN-debug] POST   /vm/state                 --> github.com/crc-org/vfkit/pkg/rest.VirtualMachineStateHandler.SetVMState-fm (3 handlers)
[GIN-debug] GET    /vm/inspect               --> github.com/crc-org/vfkit/pkg/rest.VirtualMachineInspector.Inspect-fm (3 handlers)
[GIN-debug] [WARNING] You trusted all proxies, this is NOT safe. We recommend you to set a value.
Please check https://pkg.go.dev/github.com/gin-gonic/gin#readme-don-t-trust-all-proxies for details.
[GIN-debug] Listening and serving HTTP on localhost:61272
[GIN-debug] [ERROR] listen tcp 10.26.8.212:61272: bind: can't assign requested address
FATA[0000] listen tcp 10.26.8.212:61272: bind: can't assign requested address
DEBU[0001] writing configuration file "/Users/tscherf/.config/containers/podman/machine/applehv/podman-machine-default.json"
Error: vfkit exited unexpectedly with exit code 1
DEBU[0001] Shutting down engines
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317145
