From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: Fix race condition with AMD GPU driver on boot
Date: Fri, 15 Aug 2025 09:23:46 +0000
Message-ID: <422355.c3191069387@nixpkgs.nixlore.dev>
In-Reply-To: <422355@nixpkgs.nixlore.dev>
References: <422355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422355#issuecomment-3191069387
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've discussed this issue with ElvishJerricco and K900 and we arrived at the conclusion that:
- This PR (as is) does nothing because `systemd-modules-load.service` is already a dependency
- We shouldn't add `boot.kernelModules = [ "amdgpu"];` because the race condition exists upstream, and should be fixed there

The same issue will affect other distros, and any other user who uses `ollama serve` before the driver is loaded.
I've raised https://github.com/ollama/ollama/issues/11916 for upstream.
