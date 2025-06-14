From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-optimus: blacklist "nvidia_uvm"
Date: Sat, 14 Jun 2025 06:16:38 +0000
Message-ID: <396074.c2972322617@nixpkgs.nixlore.dev>
In-Reply-To: <396074@nixpkgs.nixlore.dev>
References: <396074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396074#issuecomment-2972322617
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [3e30d62](https://github.com/NixOS/nixpkgs/commit/3e30d625e651fb9ca849b2acd7cf33d47576a5df) doesn't strike me as tested, does this actually work?

Hi sorry for late reply, so the way I'm currently making this work is via `boot.blacklistedKernelModules = [ "nvidia_uvm" ];` and `hardware.nvidiaOptimus.disable = true;` - and this is the only way it works, however, looking at the module names specified in the nix file it seems that every module name uses an `-` instead of an `_` (even though the module name is `module_name` - See the module names in https://wiki.archlinux.org/title/NVIDIA#Early_loading) which is why I had changed the module name to use `-`, let me know if this is wrong or if there's any other way to verify if we should use `_` or `-`
