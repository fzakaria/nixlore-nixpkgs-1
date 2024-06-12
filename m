From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple libXNVCtrl in system after update
Date: Wed, 12 Jun 2024 16:27:00 +0000
Message-ID: <319167.c2163457190@nixpkgs.nixlore.dev>
In-Reply-To: <319167@nixpkgs.nixlore.dev>
References: <319167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319167#issuecomment-2163457190
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @VeilSilence thanks for noticing!
> 
> The impure deployment of the library via `hardware.opengl.extraPackages` was a compromise, and so, to an extent, is the new approach. Multiple versions of the library sneaking into the closure is a possible side-effect, maybe we could polish this further. Could you post the outputs of `nix why-depends /run/current-system /nix/store/.../libXNVCTRL-...so` for each version of the library? You can also use `nixpkgs#nix-tree` for the purpose

The impure deployment has been removed in one of the PRs linked above. Since it's an interface to a versioned X protocol extension it doesn't actually matter what version you use as a client.
