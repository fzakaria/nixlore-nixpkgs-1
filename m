From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common libunwind
Date: Fri, 12 Apr 2024 18:40:19 +0000
Message-ID: <303447.c2052279953@nixpkgs.nixlore.dev>
In-Reply-To: <303447@nixpkgs.nixlore.dev>
References: <303447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303447#issuecomment-2052279953
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/17/libunwind/default.nix vs https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/18/libunwind/default.nix

LLVM 18 removes those hooks, 17 has them despite not having any patches. If we were to include the hooks only when there are patches then LLVM 17 will rebuild. We don't want rebuilds.
