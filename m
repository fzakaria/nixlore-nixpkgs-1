From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: add to release-cuda
Date: Wed, 28 May 2025 15:16:39 +0000
Message-ID: <411311.c2916728831@nixpkgs.nixlore.dev>
In-Reply-To: <411311@nixpkgs.nixlore.dev>
References: <411311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411311#issuecomment-2916728831
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01 that's probably because the perturbed transitive dependencies got substituted via the nix-community cache, so gimp3 would've been the only part of the closure left unbuilt. You can confirm that the gimp3 expression does no special handing of cuda by referring to


```console
❯ nix edit github:NixOS/nixpkgs/nixos-25.05#gimp3
```
