From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia UVM not being loaded
Date: Fri, 25 Oct 2024 21:37:40 +0000
Message-ID: <286028.c2438916343@nixpkgs.nixlore.dev>
In-Reply-To: <286028@nixpkgs.nixlore.dev>
References: <286028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286028#issuecomment-2438916343
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on the latest unstable.
I have to manually execute `sudo modprobe nvidia_uvm` for OBS to use NVENC and for Ollama to execute LLMs with CUDA

I am using open source nvidia kernel modules so I guess the issue is already tracked [here](https://github.com/NixOS/nixpkgs/issues/334180)
I also don't use `xserver.enable` because I use wayland for everything so the symptomatic fix doesn't work. 
Adding nvidia_uvm to kernelModules in my config fixes the problem for me.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.8`
 - nixpkgs: `/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source`
