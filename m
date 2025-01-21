From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.11.5 -> 0.12.1
Date: Tue, 21 Jan 2025 09:44:45 +0000
Message-ID: <375043.rc1923387628@nixpkgs.nixlore.dev>
In-Reply-To: <375043.patch.089fa2b54207@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev> <375043.patch.089fa2b54207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043#discussion_r1923387628
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -146,7 +153,7 @@ stdenv.mkDerivation rec {
>        berce
>        jtojnar
>      ];
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

@jtojnar A quick question. Technically, the update only enables the compilation of `speechd-minimal` on Darwin at the moment. However, I have pending PRs (#375450 and #375038) that update the `speechd` dependencies `svox` and `mbrola` such that they compile on Darwin. With those, `speechd` also compiles on Darwin.

So maybe for now this should remain `platforms.linux` and I could add a corresponding overwrite of `meta.platforms` to `speechd-minimal`. What do you think?
