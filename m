From: "Vcele" <Vcele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman: Weird network issue when using rootless user with home in "/var/lib/"
Date: Sat, 02 Mar 2024 11:04:37 +0000
Message-ID: <292766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292766
X-GitHub-Login: Vcele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using a rootless user with a home folder in "/var/lib/" and using a network the Error `Error: unable to find network with name or ID [name of network]: network not found` occurs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create user with home in /var/lib: e.g. `sudo useradd -m test -d /var/lib/test`
2. Create podman network: e.g. `test@vcloud ~> podman network create test`
3. Use network for container: e.g.
    ```
    test@vcloud ~> podman run --network=test ubuntu
    Error: unable to find network with name or ID test: network not found
    ```
    (debug logs see below)

### Expected behavior
Should be able to find the network as user with home folder for example in `/home/test`

### Additional context
Maybe I'm in the wrong here but I've checked all permissions and I don't have SELinux or something similar enabled.
Also I don't even see why the command is failing from the debug logs.
!!! Also all users have the appropriate `loginctl enable-linger ...` and `usermod --add-subuids 10000-65536 ...` set!!!
( For the sake of demonstrating I used the commands, but the results with declarative users are the same )

### Debug Logs

1. For failing command:
```
INFO[0000] /run/current-system/sw/bin/podman filtering at log level debug 
DEBU[0000] Called run.PersistentPreRunE(/run/current-system/sw/bin/podman run --log-level debug --network=test ubuntu) 
DEBU[0000] Using conmon: "/run/current-system/sw/bin/conmon" 
DEBU[0000] Initializing boltdb state at /var/lib/test/.local/share/containers/storage/libpod/bolt_state.db 
DEBU[0000] systemd-logind: Unknown object '/'.          
DEBU[0000] Using graph driver overlay                   
DEBU[0000] Using graph root /var/lib/test/.local/share/containers/storage 
DEBU[0000] Using run root /tmp/containers-user-1003/containers 
DEBU[0000] Using static dir /var/lib/test/.local/share/containers/storage/libpod 
DEBU[0000] Using tmp dir /run/user/1003/libpod/tmp      
DEBU[0000] Using volume path /var/lib/test/.local/share/containers/storage/volumes 
DEBU[0000] Using transient store: false                 
DEBU[0000] Not configuring container store              
DEBU[0000] Initializing event backend journald          
DEBU[0000] Configured OCI runtime krun initialization failed: no valid executable found for OCI runtime krun: invalid argument 
DEBU[0000] using runtime "crun" from $PATH: "/nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun" 
DEBU[0000] Configured OCI runtime runj initialization failed: no valid executable found for OCI runtime runj: invalid argument 
DEBU[0000] Configured OCI runtime kata initialization failed: no valid executable found for OCI runtime kata: invalid argument 
DEBU[0000] Configured OCI runtime runsc initialization failed: no valid executable found for OCI runtime runsc: invalid argument 
DEBU[0000] Configured OCI runtime youki initialization failed: no valid executable found for OCI runtime youki: invalid argument 
DEBU[0000] Configured OCI runtime ocijail initialization failed: no valid executable found for OCI runtime ocijail: invalid argument 
DEBU[0000] Configured OCI runtime crun-wasm initialization failed: no valid executable found for OCI runtime crun-wasm: invalid argument 
DEBU[0000] Using OCI runtime "/nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun" 
INFO[0000] Setting parallel job count to 4              
INFO[0000] /run/current-system/sw/bin/podman filtering at log level debug 
DEBU[0000] Called run.PersistentPreRunE(/run/current-system/sw/bin/podman run --log-level debug --network=test ubuntu) 
DEBU[0000] Using conmon: "/run/current-system/sw/bin/conmon" 
DEBU[0000] Initializing boltdb state at /var/lib/test/.local/share/containers/storage/libpod/bolt_state.db 
DEBU[0000] Overriding run root "/run/user/1003/containers" with "/tmp/containers-user-1003/containers" from database 
DEBU[0000] systemd-logind: Unknown object '/'.          
DEBU[0000] Using graph driver overlay                   
DEBU[0000] Using graph root /var/lib/test/.local/share/containers/storage 
DEBU[0000] Using run root /tmp/containers-user-1003/containers 
DEBU[0000] Using static dir /var/lib/test/.local/share/containers/storage/libpod 
DEBU[0000] Using tmp dir /run/user/1003/libpod/tmp      
DEBU[0000] Using volume path /var/lib/test/.local/share/containers/storage/volumes 
DEBU[0000] Using transient store: false                 
DEBU[0000] [graphdriver] trying provided driver "overlay" 
DEBU[0000] Cached value indicated that overlay is supported 
DEBU[0000] Cached value indicated that overlay is supported 
DEBU[0000] Cached value indicated that metacopy is not being used 
DEBU[0000] Cached value indicated that native-diff is usable 
DEBU[0000] backingFs=extfs, projectQuotaSupported=false, useNativeDiff=true, usingMetacopy=false 
DEBU[0000] Initializing event backend journald          
DEBU[0000] using runtime "crun" from $PATH: "/nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun" 
DEBU[0000] Configured OCI runtime kata initialization failed: no valid executable found for OCI runtime kata: invalid argument 
DEBU[0000] Configured OCI runtime runsc initialization failed: no valid executable found for OCI runtime runsc: invalid argument 
DEBU[0000] Configured OCI runtime youki initialization failed: no valid executable found for OCI runtime youki: invalid argument 
DEBU[0000] Configured OCI runtime ocijail initialization failed: no valid executable found for OCI runtime ocijail: invalid argument 
DEBU[0000] Configured OCI runtime crun-wasm initialization failed: no valid executable found for OCI runtime crun-wasm: invalid argument 
DEBU[0000] Configured OCI runtime runj initialization failed: no valid executable found for OCI runtime runj: invalid argument 
DEBU[0000] Configured OCI runtime krun initialization failed: no valid executable found for OCI runtime krun: invalid argument 
DEBU[0000] Using OCI runtime "/nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun" 
INFO[0000] Setting parallel job count to 4              
DEBU[0000] Successfully loaded network immich: &{immich f3c42a9ae469673028008f7e8eeddac15f938d345ba3911f68af30af53310991 bridge podman1 2024-03-02 11:32:16.438967723 +0100 CET [{{{10.89.0.0 ffffff00}} 10.89.0.1 <nil>}] [] false false true [] map[] map[] map[driver:host-local]} 
DEBU[0000] Successfully loaded network test: &{test d63cf42995739d9c6585f0fa684d31632a5ccc5bf85940ef4c42f3ca976d9498 bridge podman2 2024-03-02 11:47:53.721590981 +0100 CET [{{{10.89.1.0 ffffff00}} 10.89.1.1 <nil>}] [] false false true [] map[] map[] map[driver:host-local]} 
DEBU[0000] Successfully loaded 3 networks               
DEBU[0000] Pulling image ubuntu (policy: missing)       
DEBU[0000] Looking up image "ubuntu" in local containers storage 
DEBU[0000] Normalized platform linux/arm64 to {arm64 linux  [] } 
DEBU[0000] Loading registries configuration "/etc/containers/registries.conf" 
DEBU[0000] Trying "docker.io/library/ubuntu:latest" ... 
DEBU[0000] parsed reference into "[overlay@/var/lib/test/.local/share/containers/storage+/tmp/containers-user-1003/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Found image "ubuntu" as "docker.io/library/ubuntu:latest" in local containers storage 
DEBU[0000] Found image "ubuntu" as "docker.io/library/ubuntu:latest" in local containers storage ([overlay@/var/lib/test/.local/share/containers/storage+/tmp/containers-user-1003/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7) 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Looking up image "docker.io/library/ubuntu:latest" in local containers storage 
DEBU[0000] Normalized platform linux/arm64 to {arm64 linux  [] } 
DEBU[0000] Trying "docker.io/library/ubuntu:latest" ... 
DEBU[0000] parsed reference into "[overlay@/var/lib/test/.local/share/containers/storage+/tmp/containers-user-1003/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Found image "docker.io/library/ubuntu:latest" as "docker.io/library/ubuntu:latest" in local containers storage 
DEBU[0000] Found image "docker.io/library/ubuntu:latest" as "docker.io/library/ubuntu:latest" in local containers storage ([overlay@/var/lib/test/.local/share/containers/storage+/tmp/containers-user-1003/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7) 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Looking up image "ubuntu" in local containers storage 
DEBU[0000] Normalized platform linux/arm64 to {arm64 linux  [] } 
DEBU[0000] Trying "docker.io/library/ubuntu:latest" ... 
DEBU[0000] parsed reference into "[overlay@/var/lib/test/.local/share/containers/storage+/tmp/containers-user-1003/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Found image "ubuntu" as "docker.io/library/ubuntu:latest" in local containers storage 
DEBU[0000] Found image "ubuntu" as "docker.io/library/ubuntu:latest" in local containers storage ([overlay@/var/lib/test/.local/share/containers/storage+/tmp/containers-user-1003/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7) 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Inspecting image a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Inspecting image a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7 
DEBU[0000] Inspecting image a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7 
DEBU[0000] Inspecting image a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7 
DEBU[0000] using systemd mode: false                    
DEBU[0000] No hostname set; container's hostname will default to runtime default 
DEBU[0000] Loading default seccomp profile              
DEBU[0000] Allocated lock 5 for container 445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a 
DEBU[0000] parsed reference into "[overlay@/var/lib/test/.local/share/containers/storage+/tmp/containers-user-1003/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Cached value indicated that idmapped mounts for overlay are not supported 
DEBU[0000] Check for idmapped mounts support            
DEBU[0000] Created container "445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a" 
DEBU[0000] Container "445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a" has work directory "/var/lib/test/.local/share/containers/storage/overlay-containers/445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a/userdata" 
DEBU[0000] Container "445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a" has run directory "/tmp/containers-user-1003/containers/overlay-containers/445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a/userdata" 
DEBU[0000] Not attaching to stdin                       
DEBU[0000] Enabling signal proxying                     
DEBU[0000] overlay: mount_data=lowerdir=/var/lib/test/.local/share/containers/storage/overlay/l/T5PBTH7ROJUOHNDWIMGFK4NZEW,upperdir=/var/lib/test/.local/share/containers/storage/overlay/53938e18378746d7a7c3e22f89ddd72f62ec3ee85e3a2e83915db863c03bcc44/diff,workdir=/var/lib/test/.local/share/containers/storage/overlay/53938e18378746d7a7c3e22f89ddd72f62ec3ee85e3a2e83915db863c03bcc44/work,,userxattr 
INFO[0000] Received shutdown.Stop(), terminating!        PID=337122
DEBU[0000] Made network namespace at /run/user/1003/netns/netns-47d968dd-d047-3e3f-b483-1c19fa8793a7 for container 445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a 
DEBU[0000] The path of /etc/resolv.conf in the mount ns is "/etc/resolv.conf" 
DEBU[0000] Successfully loaded 1 networks               
DEBU[0000] Mounted container "445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a" at "/var/lib/test/.local/share/containers/storage/overlay/53938e18378746d7a7c3e22f89ddd72f62ec3ee85e3a2e83915db863c03bcc44/merged" 
DEBU[0000] Created root filesystem for container 445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a at /var/lib/test/.local/share/containers/storage/overlay/53938e18378746d7a7c3e22f89ddd72f62ec3ee85e3a2e83915db863c03bcc44/merged 
DEBU[0000] Unmounted container "445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a" 
DEBU[0000] Network is already cleaned up, skipping...   
DEBU[0000] Cleaning up container 445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a 
DEBU[0000] Network is already cleaned up, skipping...   
DEBU[0000] Container 445bc8e63726c538e9972fc014a16767eb251507ae3327f9cb0cb76d8e8a919a storage is already unmounted, skipping... 
DEBU[0000] ExitCode msg: "unable to find network with name or id test: network not found" 
Error: unable to find network with name or ID test: network not found
DEBU[0000] Shutting down engines
```
2. For successful (user with home in /home or /opt):
```
INFO[0000] /run/current-system/sw/bin/podman filtering at log level debug 
DEBU[0000] Called run.PersistentPreRunE(/run/current-system/sw/bin/podman run --log-level debug --network=test ubuntu) 
DEBU[0000] Using conmon: "/run/current-system/sw/bin/conmon" 
DEBU[0000] Initializing boltdb state at /home/container-immich/.local/share/containers/storage/libpod/bolt_state.db 
DEBU[0000] systemd-logind: Unknown object '/'.          
DEBU[0000] Using graph driver overlay                   
DEBU[0000] Using graph root /home/container-immich/.local/share/containers/storage 
DEBU[0000] Using run root /tmp/containers-user-1002/containers 
DEBU[0000] Using static dir /home/container-immich/.local/share/containers/storage/libpod 
DEBU[0000] Using tmp dir /run/user/1002/libpod/tmp      
DEBU[0000] Using volume path /home/container-immich/.local/share/containers/storage/volumes 
DEBU[0000] Using transient store: false                 
DEBU[0000] Not configuring container store              
DEBU[0000] Initializing event backend journald          
DEBU[0000] Configured OCI runtime runj initialization failed: no valid executable found for OCI runtime runj: invalid argument 
DEBU[0000] Configured OCI runtime kata initialization failed: no valid executable found for OCI runtime kata: invalid argument 
DEBU[0000] Configured OCI runtime youki initialization failed: no valid executable found for OCI runtime youki: invalid argument 
DEBU[0000] Configured OCI runtime krun initialization failed: no valid executable found for OCI runtime krun: invalid argument 
DEBU[0000] Configured OCI runtime ocijail initialization failed: no valid executable found for OCI runtime ocijail: invalid argument 
DEBU[0000] using runtime "crun" from $PATH: "/nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun" 
DEBU[0000] Configured OCI runtime crun-wasm initialization failed: no valid executable found for OCI runtime crun-wasm: invalid argument 
DEBU[0000] Configured OCI runtime runsc initialization failed: no valid executable found for OCI runtime runsc: invalid argument 
DEBU[0000] Using OCI runtime "/nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun" 
INFO[0000] Setting parallel job count to 4              
INFO[0000] /run/current-system/sw/bin/podman filtering at log level debug 
DEBU[0000] Called run.PersistentPreRunE(/run/current-system/sw/bin/podman run --log-level debug --network=test ubuntu) 
DEBU[0000] Using conmon: "/run/current-system/sw/bin/conmon" 
DEBU[0000] Initializing boltdb state at /home/container-immich/.local/share/containers/storage/libpod/bolt_state.db 
DEBU[0000] Overriding run root "/run/user/1002/containers" with "/tmp/containers-user-1002/containers" from database 
DEBU[0000] systemd-logind: Unknown object '/'.          
DEBU[0000] Using graph driver overlay                   
DEBU[0000] Using graph root /home/container-immich/.local/share/containers/storage 
DEBU[0000] Using run root /tmp/containers-user-1002/containers 
DEBU[0000] Using static dir /home/container-immich/.local/share/containers/storage/libpod 
DEBU[0000] Using tmp dir /run/user/1002/libpod/tmp      
DEBU[0000] Using volume path /home/container-immich/.local/share/containers/storage/volumes 
DEBU[0000] Using transient store: false                 
DEBU[0000] [graphdriver] trying provided driver "overlay" 
DEBU[0000] Cached value indicated that overlay is supported 
DEBU[0000] Cached value indicated that overlay is supported 
DEBU[0000] Cached value indicated that metacopy is not being used 
DEBU[0000] Cached value indicated that native-diff is usable 
DEBU[0000] backingFs=extfs, projectQuotaSupported=false, useNativeDiff=true, usingMetacopy=false 
DEBU[0000] Initializing event backend journald          
DEBU[0000] Configured OCI runtime runj initialization failed: no valid executable found for OCI runtime runj: invalid argument 
DEBU[0000] Configured OCI runtime kata initialization failed: no valid executable found for OCI runtime kata: invalid argument 
DEBU[0000] Configured OCI runtime runsc initialization failed: no valid executable found for OCI runtime runsc: invalid argument 
DEBU[0000] using runtime "crun" from $PATH: "/nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun" 
DEBU[0000] Configured OCI runtime crun-wasm initialization failed: no valid executable found for OCI runtime crun-wasm: invalid argument 
DEBU[0000] Configured OCI runtime youki initialization failed: no valid executable found for OCI runtime youki: invalid argument 
DEBU[0000] Configured OCI runtime krun initialization failed: no valid executable found for OCI runtime krun: invalid argument 
DEBU[0000] Configured OCI runtime ocijail initialization failed: no valid executable found for OCI runtime ocijail: invalid argument 
DEBU[0000] Using OCI runtime "/nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun" 
INFO[0000] Setting parallel job count to 4              
DEBU[0000] Successfully loaded network immich: &{immich 75f7c9aba427455dacf6e7434eae1995a384e66a765795154ebc232430f59b2f bridge podman1 2024-03-01 23:29:08.178553105 +0100 CET [{{{10.89.0.0 ffffff00}} 10.89.0.1 <nil>}] [] false false true [] map[] map[] map[driver:host-local]} 
DEBU[0000] Successfully loaded network immich_default: &{immich_default ded8e4477d11e2c62ad78222a4ccf44d759ba4770c5bac10e2e49c3d0cf881ca bridge podman2 2024-03-01 23:36:05.52711553 +0100 CET [{{{10.89.1.0 ffffff00}} 10.89.1.1 <nil>}] [] false false true [] map[com.docker.compose.project:immich io.podman.compose.project:immich] map[] map[driver:host-local]} 
DEBU[0000] Successfully loaded network test: &{test 6a750b9b0fe91b4829235c3465fb51aa90aa26e138bba681de07f21ef389fef4 bridge podman3 2024-03-02 11:59:34.932256332 +0100 CET [{{{10.89.2.0 ffffff00}} 10.89.2.1 <nil>}] [] false false true [] map[] map[] map[driver:host-local]} 
DEBU[0000] Successfully loaded 4 networks               
DEBU[0000] Pulling image ubuntu (policy: missing)       
DEBU[0000] Looking up image "ubuntu" in local containers storage 
DEBU[0000] Normalized platform linux/arm64 to {arm64 linux  [] } 
DEBU[0000] Loading registries configuration "/etc/containers/registries.conf" 
DEBU[0000] Trying "docker.io/library/ubuntu:latest" ... 
DEBU[0000] parsed reference into "[overlay@/home/container-immich/.local/share/containers/storage+/tmp/containers-user-1002/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Found image "ubuntu" as "docker.io/library/ubuntu:latest" in local containers storage 
DEBU[0000] Found image "ubuntu" as "docker.io/library/ubuntu:latest" in local containers storage ([overlay@/home/container-immich/.local/share/containers/storage+/tmp/containers-user-1002/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7) 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Looking up image "docker.io/library/ubuntu:latest" in local containers storage 
DEBU[0000] Normalized platform linux/arm64 to {arm64 linux  [] } 
DEBU[0000] Trying "docker.io/library/ubuntu:latest" ... 
DEBU[0000] parsed reference into "[overlay@/home/container-immich/.local/share/containers/storage+/tmp/containers-user-1002/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Found image "docker.io/library/ubuntu:latest" as "docker.io/library/ubuntu:latest" in local containers storage 
DEBU[0000] Found image "docker.io/library/ubuntu:latest" as "docker.io/library/ubuntu:latest" in local containers storage ([overlay@/home/container-immich/.local/share/containers/storage+/tmp/containers-user-1002/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7) 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Looking up image "ubuntu" in local containers storage 
DEBU[0000] Normalized platform linux/arm64 to {arm64 linux  [] } 
DEBU[0000] Trying "docker.io/library/ubuntu:latest" ... 
DEBU[0000] parsed reference into "[overlay@/home/container-immich/.local/share/containers/storage+/tmp/containers-user-1002/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Found image "ubuntu" as "docker.io/library/ubuntu:latest" in local containers storage 
DEBU[0000] Found image "ubuntu" as "docker.io/library/ubuntu:latest" in local containers storage ([overlay@/home/container-immich/.local/share/containers/storage+/tmp/containers-user-1002/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7) 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Inspecting image a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Inspecting image a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7 
DEBU[0000] Inspecting image a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7 
DEBU[0000] Inspecting image a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7 
DEBU[0000] using systemd mode: false                    
DEBU[0000] No hostname set; container's hostname will default to runtime default 
DEBU[0000] Loading default seccomp profile              
DEBU[0000] Allocated lock 21 for container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c 
DEBU[0000] parsed reference into "[overlay@/home/container-immich/.local/share/containers/storage+/tmp/containers-user-1002/containers]@a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] exporting opaque data as blob "sha256:a50ab9f167975489853cbffd2be3bcadab3a9da27faf390ac48603c60d5c59e7" 
DEBU[0000] Cached value indicated that idmapped mounts for overlay are not supported 
DEBU[0000] Check for idmapped mounts support            
DEBU[0000] Created container "e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c" 
DEBU[0000] Container "e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c" has work directory "/home/container-immich/.local/share/containers/storage/overlay-containers/e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c/userdata" 
DEBU[0000] Container "e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c" has run directory "/tmp/containers-user-1002/containers/overlay-containers/e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c/userdata" 
DEBU[0000] Not attaching to stdin                       
INFO[0000] Received shutdown.Stop(), terminating!        PID=337278
DEBU[0000] Enabling signal proxying                     
DEBU[0000] overlay: mount_data=lowerdir=/home/container-immich/.local/share/containers/storage/overlay/l/6STEKNQAEUPO2YPAJXGUMGBPL4,upperdir=/home/container-immich/.local/share/containers/storage/overlay/e3dea6b21038b63c3bb87cede1eed8174e02888e9f047a4581f27caf2ad970af/diff,workdir=/home/container-immich/.local/share/containers/storage/overlay/e3dea6b21038b63c3bb87cede1eed8174e02888e9f047a4581f27caf2ad970af/work,,userxattr 
DEBU[0000] Mounted container "e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c" at "/home/container-immich/.local/share/containers/storage/overlay/e3dea6b21038b63c3bb87cede1eed8174e02888e9f047a4581f27caf2ad970af/merged" 
DEBU[0000] Created root filesystem for container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c at /home/container-immich/.local/share/containers/storage/overlay/e3dea6b21038b63c3bb87cede1eed8174e02888e9f047a4581f27caf2ad970af/merged 
DEBU[0000] Made network namespace at /run/user/1002/netns/netns-57f47a8d-220b-0931-b51a-3609df5e25e5 for container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c 
DEBU[0000] The path of /etc/resolv.conf in the mount ns is "/etc/resolv.conf" 
[DEBUG netavark::network::validation] "Validating network namespace..."
[DEBUG netavark::commands::setup] "Setting up..."
[INFO  netavark::firewall] Using iptables firewall driver
[DEBUG netavark::network::bridge] Setup network test
[DEBUG netavark::network::bridge] Container interface name: eth0 with IP addresses [10.89.2.2/24]
[DEBUG netavark::network::bridge] Bridge name: podman3 with IP addresses [10.89.2.1/24]
[DEBUG netavark::network::core_utils] Setting sysctl value for net.ipv4.ip_forward to 1
[DEBUG netavark::network::core_utils] Setting sysctl value for /proc/sys/net/ipv6/conf/eth0/autoconf to 0
[INFO  netavark::network::netlink] Adding route (dest: 0.0.0.0/0 ,gw: 10.89.2.1, metric 100)
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK-EE26B0DD4AF7E created on table nat
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK_ISOLATION_2 exists on table filter
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK_ISOLATION_2 exists on table filter
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK_ISOLATION_3 exists on table filter
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK_ISOLATION_3 exists on table filter
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK_FORWARD exists on table filter
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK_FORWARD exists on table filter
[DEBUG netavark::firewall::varktables::helpers] rule -d 10.89.2.0/24 -j ACCEPT created on table nat and chain NETAVARK-EE26B0DD4AF7E
[DEBUG netavark::firewall::varktables::helpers] rule ! -d 224.0.0.0/4 -j MASQUERADE created on table nat and chain NETAVARK-EE26B0DD4AF7E
[DEBUG netavark::firewall::varktables::helpers] rule -s 10.89.2.0/24 -j NETAVARK-EE26B0DD4AF7E created on table nat and chain POSTROUTING
[DEBUG netavark::firewall::varktables::helpers] rule -d 10.89.2.0/24 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT created on table filter and chain NETAVARK_FORWARD
[DEBUG netavark::firewall::varktables::helpers] rule -s 10.89.2.0/24 -j ACCEPT created on table filter and chain NETAVARK_FORWARD
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK-HOSTPORT-SETMARK exists on table nat
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK-HOSTPORT-SETMARK exists on table nat
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK-HOSTPORT-MASQ exists on table nat
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK-HOSTPORT-MASQ exists on table nat
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK-HOSTPORT-DNAT exists on table nat
[DEBUG netavark::firewall::varktables::helpers] chain NETAVARK-HOSTPORT-DNAT exists on table nat
[DEBUG netavark::firewall::varktables::helpers] rule -j MARK  --set-xmark 0x2000/0x2000 exists on table nat and chain NETAVARK-HOSTPORT-SETMARK
[DEBUG netavark::firewall::varktables::helpers] rule -j MASQUERADE -m comment --comment 'netavark portfw masq mark' -m mark --mark 0x2000/0x2000 exists on table nat and chain NETAVARK-HOSTPORT-MASQ
[DEBUG netavark::firewall::varktables::helpers] rule -j NETAVARK-HOSTPORT-DNAT -m addrtype --dst-type LOCAL exists on table nat and chain PREROUTING
[DEBUG netavark::firewall::varktables::helpers] rule -j NETAVARK-HOSTPORT-DNAT -m addrtype --dst-type LOCAL exists on table nat and chain OUTPUT
[DEBUG netavark::commands::setup] {
        "test": StatusBlock {
            dns_search_domains: Some(
                [
                    "dns.podman",
                ],
            ),
            dns_server_ips: Some(
                [
                    10.89.2.1,
                ],
            ),
            interfaces: Some(
                {
                    "eth0": NetInterface {
                        mac_address: "9e:bf:05:8e:1a:07",
                        subnets: Some(
                            [
                                NetAddress {
                                    gateway: Some(
                                        10.89.2.1,
                                    ),
                                    ipnet: 10.89.2.2/24,
                                },
                            ],
                        ),
                    },
                },
            ),
        },
    }
[DEBUG netavark::commands::setup] "Setup complete"
DEBU[0000] /etc/system-fips does not exist on host, not mounting FIPS mode subscription 
DEBU[0000] Setting Cgroups for container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c to user.slice:libpod:e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c 
DEBU[0000] reading hooks from /usr/share/containers/oci/hooks.d 
DEBU[0000] Workdir "/" resolved to host path "/home/container-immich/.local/share/containers/storage/overlay/e3dea6b21038b63c3bb87cede1eed8174e02888e9f047a4581f27caf2ad970af/merged" 
DEBU[0000] Created OCI spec for container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c at /home/container-immich/.local/share/containers/storage/overlay-containers/e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c/userdata/config.json 
DEBU[0000] /run/current-system/sw/bin/conmon messages will be logged to syslog 
DEBU[0000] running conmon: /run/current-system/sw/bin/conmon  args="[--api-version 1 -c e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c -u e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c -r /nix/store/4w7xjfblphh28imz8gijg9qnjxc7lmfw-crun-1.12/bin/crun -b /home/container-immich/.local/share/containers/storage/overlay-containers/e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c/userdata -p /tmp/containers-user-1002/containers/overlay-containers/e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c/userdata/pidfile -n stoic_tu --exit-dir /run/user/1002/libpod/tmp/exits --full-attach -s -l journald --log-level debug --syslog --conmon-pidfile /tmp/containers-user-1002/containers/overlay-containers/e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c/userdata/conmon.pid --exit-command /nix/store/ylca9qkmdndjwmz9vlgi45gbq801wbh2-podman-4.7.2/bin/.podman-wrapped --exit-command-arg --root --exit-command-arg /home/container-immich/.local/share/containers/storage --exit-command-arg --runroot --exit-command-arg /tmp/containers-user-1002/containers --exit-command-arg --log-level --exit-command-arg debug --exit-command-arg --cgroup-manager --exit-command-arg systemd --exit-command-arg --tmpdir --exit-command-arg /run/user/1002/libpod/tmp --exit-command-arg --network-config-dir --exit-command-arg  --exit-command-arg --network-backend --exit-command-arg netavark --exit-command-arg --volumepath --exit-command-arg /home/container-immich/.local/share/containers/storage/volumes --exit-command-arg --db-backend --exit-command-arg boltdb --exit-command-arg --transient-store=false --exit-command-arg --runtime --exit-command-arg crun --exit-command-arg --storage-driver --exit-command-arg overlay --exit-command-arg --events-backend --exit-command-arg journald --exit-command-arg --syslog --exit-command-arg container --exit-command-arg cleanup --exit-command-arg e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c]"
INFO[0000] Running conmon under slice user.slice and unitName libpod-conmon-e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c.scope 
[conmon:d]: failed to write to /proc/self/oom_score_adj: Permission denied

DEBU[0000] Received: 337329                             
INFO[0000] Got Conmon PID as 337327                     
DEBU[0000] Created container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c in OCI runtime 
DEBU[0000] Adding nameserver(s) from network status of '["10.89.2.1"]' 
DEBU[0000] Adding search domain(s) from network status of '["dns.podman"]' 
DEBU[0000] Attaching to container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c 
DEBU[0000] Starting container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c with command [/bin/bash] 
DEBU[0000] Started container e5e3815cd0f19785dbea45a14f1f487b4ba7c2c82d4e322a007f3bc1f4a86f2c 
DEBU[0000] Notify sent successfully                     
DEBU[0000] Called run.PersistentPostRunE(/run/current-system/sw/bin/podman run --log-level debug --network=test ubuntu) 
DEBU[0000] Shutting down engines
```
### Notify maintainers
@marsam
@orivej

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.20240226.b7ee09c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292766
