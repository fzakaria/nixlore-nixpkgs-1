From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PCBox: init at r14275.86b6d80
Date: Tue, 28 May 2024 14:02:27 +0000
Message-ID: <315257.rc1617304517@nixpkgs.nixlore.dev>
In-Reply-To: <315257.rc1616680200@nixpkgs.nixlore.dev>
References: <315257@nixpkgs.nixlore.dev> <315257.rc1616680200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315257#discussion_r1617304517
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcbox/default.nix b/pkgs/applications/emulators/pcbox/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
> +  enableVncRenderer ? false,
> +  unfreeEnableDiscord ? false,
> +  unfreeEnableRoms ? false,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "PCBox";

Hmm. As far as I can tell, there is no convention that `pname` should be lowercase. The only relevant convention for `pname` I could find is [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) and it suggests that the `pname` should match the upstream package name. Practically speaking, there is _definitely_ no shortage of instances of uppercase `pname`s in Nixpkgs:
```
$ rg "pname = \"[A-Z]" | wc -l   
12534
```

I chose `86Box` with a capital B to match what I think the upstream authors intended for their package name to be, based on the names of their artifacts, binaries, etc. even though it is called `86box` in Debian and the AUR, because _typically_ those packages would stick to lowercase regardless of the upstream (whereas Nixpkgs generally does not do this.)

That said, it doesn't seem like Nixpkgs perfectly adheres to what I am describing: `NetworkManager` has a `pname` of `networkmanager` even though it is pretty unambiguous that it should be capitalized. That said, some `NetworkManager` plugins do use the `NetworkManager` capitalization as you'd expect. And, PCBox doesn't yet have any artifacts to reference, so it's unclear that they will stick with this nomenclature too.

It's a pretty minor detail in the grand scheme of things, and won't really make much of a difference, but I was pretty deliberate about this with the 86Box derivation so I wanted to explain myself.
