From: "Hegz" <Hegz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Sun, 10 Aug 2025 05:36:46 +0000
Message-ID: <412324.c3172384961@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3172384961
X-GitHub-Login: Hegz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A different work around without using the overlay: patching the file "/var/run/cdi/nvidia-container-toolkit.json"
to remove the create-symlinks lines from under containerEdits.hooks
```
125,129c125,126                                                                              
<           "nvidia-cdi-hook",      
<           "create-symlinks",                                                               
<           "--link",                                                                        
<           "../libnvidia-allocator.so.1::/nix/store/rpzimg8mzn568ck54ds5rbrgmk53g5b4-nvidia-x11-570.153.02-6.12.41/lib/gbm/nvidia-drm_gbm.so"
<         ],
---                          
>           "nvidia-cdi-hook"                                                                                                                                                              
>         ],                                                                                                                                                                                
138,146c135,136      
<           "nvidia-cdi-hook",
<           "create-symlinks",                                                               
<           "--link",                 
<           "libGLX_nvidia.so.570.153.02::/nix/store/rpzimg8mzn568ck54ds5rbrgmk53g5b4-nvidia-x11-570.153.02-6.12.41/lib/libGLX_indirect.so.0",
<           "--link",
<           "libcuda.so.1::/nix/store/rpzimg8mzn568ck54ds5rbrgmk53g5b4-nvidia-x11-570.153.02-6.12.41/lib/libcuda.so",
<           "--link",
<           "libnvidia-opticalflow.so.1::/nix/store/rpzimg8mzn568ck54ds5rbrgmk53g5b4-nvidia-x11-570.153.02-6.12.41/lib/libnvidia-opticalflow.so"
<         ],                                                                                 
---                                                                                          
>           "nvidia-cdi-hook"
>         ],   
```
I'm unsure how to make this permanent.
