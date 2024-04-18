From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 16:41:42 +0000
Message-ID: <304942.rc1571077359@nixpkgs.nixlore.dev>
In-Reply-To: <304942.rc1569915517@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.rc1569915517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1571077359
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednaffe/package.nix b/pkgs/by-name/me/mednaffe/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  gtk3,
> +  mednafen,
> +  pkg-config,
> +  stdenv,
> +  wrapGAppsHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

> I am aware, however I believe the change should be made with a purpose.

"Getting rid of `rec` (and other bad design patterns)" is a purpose, I suppose.

> Is there an RFC or issue about treewide removal of rec?

Reasoning backwards it is.

First, technically there is no need of a "treewide-rec-banish RFC" to banish `rec` from Nixpkgs.

Second, refactoring the expressions I maintain is in my discretion.

Third, objectively the code is not worse than before; it is still perfectly readable and understandable.

Fourth, and related to second, subjectively the code is better since it avoids pitfalls from bad design patterns, and it is better to me to maintain and improve it.

> The way it is upstream works fine currently.

Not a sufficient reason to hinder code refactoring.

> That nix.dev page recommends using let...in as an option.

Yes, and I do use it sometimes. 

But this nix.dev tutorial recommends let-in because, among other things, its purpose is to use more general approaches, especially in external codebases that will not necessarily have direct access to Nixpkgs.

Also, things like #119942 did not exist in that time.
