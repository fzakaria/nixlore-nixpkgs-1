From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Sat, 15 Nov 2025 15:17:47 +0000
Message-ID: <372135.c3536582953@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-3536582953
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as i did originally suspect it seems like an nvidia-specific issue with the way we are wrapping.

for now, I've decided to host my own derivation of osu-lazer-bin which patches deps (thanks to fufexan for the original drv): https://gitlab.com/fazzi/nixohess/-/blob/main/parts/pkgs/packages/osu-lazer-bin.nix?ref_type=heads

You can add my flake as an input, and then use my package with `inputs.nixohess.packages.${pkgs.stdenv.hostPlatform.system}.osu-lazer-bin`.

You can also override it like I did here https://gitlab.com/fazzi/nixohess/-/blob/main/modules/programs/osu.nix?ref_type=heads#L13

For those having this issue, try this out and let me know how it goes
