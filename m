From: "ef4203" <ef4203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use docker in nix-build
Date: Sat, 23 Mar 2024 19:18:09 +0000
Message-ID: <298427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298427
X-GitHub-Login: ef4203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to use docker in a derivation build, despite having the `uid-range` feature enabled it is not possible to use `docker image load`. The docker daemon looks like it indicates success, executing a `docker image load` however fails.

### Steps To Reproduce
Create a derivation and try to start docker and load an image fetched by the helper
```nix
  my-derivation = pkgs.stdenv.mkDerivation rec {
    pname = "test";
    version = "1.0.0";

    src = pkgs.dockerTools.pullImage {
      imageName = "ubuntu";
      imageDigest = "sha256:bce129bec07bab56ada102d312ebcfe70463885bdf68fb32182974bd994816e0";
      sha256 = "sha256-LKWYygBgygXoRbwUN4HpNOQO3GNZ/IkoCUU3Wh7M0io=";
      os = "linux";
      arch = "x86_64";
    };
    nativeBuildInputs = [ pkgs.sudo pkgs.docker pkgs.su ];
    requiredSystemFeatures = [ "uid-range" ];
    installPhase = ''
      ${pkgs.docker}/bin/dockerd &
      sleep 1
      ${pkgs.docker}/bin/docker image load -i $src
    '';
  };
```
Console output:
```
...
INFO[2024-03-23T20:11:59.451422923Z] serving...                                    address=/var/run/docker/containerd/containerd-debug.sock
INFO[2024-03-23T20:11:59.451460864Z] serving...                                    address=/var/run/docker/containerd/containerd.sock.ttrpc
INFO[2024-03-23T20:11:59.451492173Z] serving...                                    address=/var/run/docker/containerd/containerd.sock
INFO[2024-03-23T20:11:59.451499777Z] containerd successfully booted in 0.111962s  
INFO[2024-03-23T20:12:00.680982045Z] Loading containers: start.                   
INFO[2024-03-23T20:12:00.929272460Z] Loading containers: done.                    
WARN[2024-03-23T20:12:00.930092788Z] Could not get operating system name: open /usr/lib/os-release: no such file or directory 
WARN[2024-03-23T20:12:00.930118095Z] Could not get operating system version: open /usr/lib/os-release: no such file or directory 
WARN[2024-03-23T20:12:00.982600157Z] Not using native diff for overlay2, this may cause degraded performance for building images: running in a user namespace  storage-driver=overlay2
WARN[2024-03-23T20:12:00.982713570Z] WARNING: No memory limit support             
WARN[2024-03-23T20:12:00.982720152Z] WARNING: No swap limit support               
WARN[2024-03-23T20:12:00.982724130Z] WARNING: No kernel memory TCP limit support  
WARN[2024-03-23T20:12:00.982728738Z] WARNING: No oom kill disable support         
WARN[2024-03-23T20:12:00.982732295Z] WARNING: No cpu cfs quota support            
WARN[2024-03-23T20:12:00.982735551Z] WARNING: No cpu cfs period support           
WARN[2024-03-23T20:12:00.982738386Z] WARNING: No cpu shares support               
WARN[2024-03-23T20:12:00.982741422Z] WARNING: No cpuset support                   
WARN[2024-03-23T20:12:00.982744478Z] WARNING: No blkio throttle.read_bps_device support 
WARN[2024-03-23T20:12:00.982747564Z] WARNING: No blkio throttle.write_bps_device support 
WARN[2024-03-23T20:12:00.982750739Z] WARNING: No blkio throttle.read_iops_device support 
WARN[2024-03-23T20:12:00.982753765Z] WARNING: No blkio throttle.write_iops_device support 
INFO[2024-03-23T20:12:00.982764836Z] Docker daemon                                 commit=v24.0.5 graphdriver=overlay2 version=24.0.5
INFO[2024-03-23T20:12:00.983590063Z] Daemon has completed initialization          
INFO[2024-03-23T20:12:01.242833053Z] API listen on /var/run/docker.sock 

chmod /usr/bin/chage: operation not permitted
```

### Expected behavior
With the `uid-range` feature I should be able to use docker inside a derivation build.

### Metadata
Nix version
```
nix (Nix) 2.21.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298427
