From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Sun, 28 Jul 2024 13:06:52 +0000
Message-ID: <322400.c2254513487@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2254513487
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
λ docker info|grep -i runtime                                                                                                                                                                              
 Runtimes: io.containerd.runc.v2 runc
 Default Runtime: runc
 ```

After setting daemon settings:
```nix
  hardware.nvidia-container-toolkit.enable = true; # TODO: this is the newer one
  virtualisation.docker = {
    # enableNvidia = true; # deprecated usage (but sets runtime and executables correctly in the host)
    package = pkgs.docker_25;
    daemon.settings = {
        default-runtime = "nvidia";
        runtimes.nvidia.path = "${pkgs.nvidia-docker}/bin/nvidia-container-runtime";
        exec-opts = ["native.cgroupdriver=cgroupfs"];
    };
  };

```

```
λ docker info|grep -i runtime                                                                                                                                                                                                                                                                                             
 Runtimes: io.containerd.runc.v2 nvidia runc
 Default Runtime: nvidia
```

Is `hardware.nvidia-container-toolkit.enable` supposed to update the daemon settings that I had to set manually here?^
