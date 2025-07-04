From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: Fix race condition with AMD GPU driver on boot
Date: Fri, 04 Jul 2025 09:47:11 +0000
Message-ID: <422355.c3035253781@nixpkgs.nixlore.dev>
In-Reply-To: <422355@nixpkgs.nixlore.dev>
References: <422355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422355#issuecomment-3035253781
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebuilt my system with the change (and `boot.kernelModules = [ "amdgpu" ];`), rebooted 5 times and checked that Ollama uses the GPU.
I've also run the automated tests `nixosTests.ollama`, `nixosTests.ollama-cuda`, and `nixosTests.ollama-rocm`.
