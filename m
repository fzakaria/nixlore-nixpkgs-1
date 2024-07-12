From: "klein-davis" <klein-davis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocm-llvm-compiler-rt-6.0.2
Date: Fri, 12 Jul 2024 00:49:48 +0000
Message-ID: <326394.c2224226819@nixpkgs.nixlore.dev>
In-Reply-To: <326394@nixpkgs.nixlore.dev>
References: <326394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326394#issuecomment-2224226819
X-GitHub-Login: klein-davis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. I ran ```nix flake update``` at about 4:00 PM CST to update my flake.lock to the latest nixos unstable and after running ```sudo nixos-rebuild switch --flake .#laptop``` I got the same error that led me here. What fixed it for me was to remove ```pkgs.rocm-opencl-icd``` from my configuration.nix, so that appears to be the culprit.
