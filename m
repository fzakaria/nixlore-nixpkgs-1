From: "gotjoshua" <gotjoshua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp only binding to ipv6 and not using port settings from ini
Date: Wed, 17 Apr 2024 17:51:17 +0000
Message-ID: <304855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304855
X-GitHub-Login: gotjoshua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
xrdp only binding to ipv6 and not using port settings from ini as the default port setting is passed via cli and trumps settings from the ini

### Steps To Reproduce
Steps to reproduce the behavior:
1. use this gist https://gist.github.com/gotjoshua/3d7c51a76b3d74b213fc86e32cea3935
2. exclude the systemd section https://gist.github.com/gotjoshua/3d7c51a76b3d74b213fc86e32cea3935#file-configuration-nix-L38-L46
3. notice that the /etc/xrdp/ files are patched, but the port settings from xrdp.ini is not used

### Expected behavior
1. the port variable ought to be a string and be used to patch the ini (not passed to the cli)
  - then one could just use ini syntax directly like `services.xrdp.port = "tcp://:3389";`
2. the service should use the /etc/xrdp ini files
3. by default the service should bind to both ipv4 and 6

### Screenshots
without the systemd ExecStart patch it only binds ipv6
![image](https://github.com/NixOS/nixpkgs/assets/8686454/bc326cbd-8c67-4d91-859e-6841031c97c8)

the ini file is used, via the direct nix store path (rather than /etc/xrdp/
![image](https://github.com/NixOS/nixpkgs/assets/8686454/5b4abf78-8f1a-4f94-8994-f960a41d52b8)
```console
$ sudo systemctl status xrdp.service
● xrdp.service - xrdp daemon
     Loaded: loaded (/etc/systemd/system/xrdp.service; enabled; preset: enabled)
     Active: active (running) since Wed 2024-04-17 20:37:42 WEST; 3min 36s ago
    Process: 325011 ExecStartPre=/nix/store/dyf3vgbq1lhpks3qrc4i5zjvaj4xzmv8-unit-script-xrdp-pre-start/bin/xrdp-pre-start (code=exited, status=0/SUCCESS)
   Main PID: 325055 (xrdp)
         IP: 0B in, 0B out
      Tasks: 1 (limit: 76411)
     Memory: 1.0M ()
        CPU: 9ms
     CGroup: /system.slice/xrdp.service
             └─325055 /nix/store/01zd6sxkym5a3aj6miwn2ip1id57bn82-xrdp-0.9.25.1/bin/xrdp --nodaemon --port 3389 --config /nix/store/l8i6gamqjdn4h0f8n7b6jl69ks7kg0zp-xrdp.conf/xrdp.ini

Apr 17 20:37:42 gotjosh-icase systemd[1]: Starting xrdp daemon...
Apr 17 20:37:42 gotjosh-icase systemd[1]: Started xrdp daemon.
```
### Notify maintainers
@nagy @pennae @chvp 


### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240406.ff0dbd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(gotjosh): `""`
 - nixpkgs: `/nix/store/j10523yhkcc34478azkgcl70yzcx6j2j-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304855
