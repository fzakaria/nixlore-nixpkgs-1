From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Fri, 20 Sep 2024 22:02:48 +0000
Message-ID: <336069.c2364675599@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2364675599
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me on macOS it's broken like seen with OpenGL- or Software-Frontend but works with WebGpu. 

Cannot get it to correctly display on my NixOS VirtualBox VM (x86_64-linux) with 3D accelleration activated and VMSVGA Graphics Controller.
Wont start with WebGpu und is rendering broken with OpenGL or Software. 

It seems to be broken since Rust 1.80 upgrade: 
 * using a58bc8ad779655e790115244571758e8de055e3d, it does work (still Rust 1.79)
 * with c3aa7b8938b17aebd2deecf7be0636000d62a2b9 it broke (due to 1.80 upgrade) 
 * after e57228512561add2e46812f3e61a7304b46a7958 it builds again, but the display is broken

I took the two upper commits from [Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/tested/all?page=1) and the last one is of course your fix-merge-commit, @SuperSandro2000. 

Either something related broke inbetween or it is actually something around the Rust 1.80-Migration. Unfortunately however, I have no clue about Rust. 🐱 


Thanks for your efforts, maintaining the package!
