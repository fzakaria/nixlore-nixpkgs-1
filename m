From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Tue, 04 Feb 2025 01:43:34 +0000
Message-ID: <359365.c2632570020@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2632570020
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @codgician

I've identified something that is still broken :
![image](https://github.com/user-attachments/assets/1ee81779-8904-4de0-ab82-593b91d87d38)

Running commands from (Operations > RunShellScripts > try to run anything) it mentions that the binary it's executing is missing libraries, I think we could dirty fix this by wrapping the binary that is running with `steam-run` but I have no idea what would the best and elegant way to solve this.

Edit :

I've also seen this failure from cloud-init :
```python
2025-02-04 01:36:18,764 - util.py[DEBUG]: Writing to /etc/ssh/sshd_config - wb: [444] 951 bytes
2025-02-04 01:36:18,765 - handlers.py[DEBUG]: finish: modules-config/config-set-passwords: FAIL: running config-set-passwords with frequency once-per-instance
2025-02-04 01:36:18,765 - util.py[WARNING]: Running module set-passwords (<module 'cloudinit.config.cc_set_passwords' from '/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/config/cc_set_passwords.py>
2025-02-04 01:36:18,765 - util.py[DEBUG]: Running module set-passwords (<module 'cloudinit.config.cc_set_passwords' from '/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/config/cc_set_passwords.py'>>
Traceback (most recent call last):
  File "/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/config/modules.py", line 286, in _run_modules
    ran, _r = cc.run(
              ^^^^^^^
  File "/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/cloud.py", line 71, in run
    return self._runners.run(name, functor, args, freq, clear_on_fail)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/helpers.py", line 156, in run
    results = functor(**args)
              ^^^^^^^^^^^^^^^
  File "/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/config/cc_set_passwords.py", line 242, in handle
    handle_ssh_pwauth(cfg.get("ssh_pwauth"), distro)
  File "/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/config/cc_set_passwords.py", line 91, in handle_ssh_pwauth
    updated = update_ssh_config({cfg_name: cfg_val})
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/ssh_util.py", line 576, in update_ssh_config
    util.write_file(
  File "/nix/store/pnzfd1i9vpwgya39h80ih980p28ifh5a-cloud-init-24.2/lib/python3.12/site-packages/cloudinit/util.py", line 2291, in write_file
    with open(filename, omode) as fh:
         ^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/etc/ssh/sshd_config'
```
This can probably be improved in a follow up PR
