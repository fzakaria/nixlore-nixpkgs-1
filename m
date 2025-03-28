From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adminer: 5.0.5 -> 5.1.0
Date: Fri, 28 Mar 2025 20:41:43 +0000
Message-ID: <394046.rc2019325029@nixpkgs.nixlore.dev>
In-Reply-To: <394046.patch.092322401f89@nixpkgs.nixlore.dev>
References: <394046@nixpkgs.nixlore.dev> <394046.patch.092322401f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394046#discussion_r2019325029
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
>      unzip
>    ];
>  
> +  # Patch composer.json by inserting a "version" field using the derivation’s version.
> +  patchPhase = ''

Overriding `patchPhase` breaks `patches` field. Use `prePatch` or `postPatch` instead. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md> for more info.

Also, the comment should be inside the string so that if more commands are added, it is not unclear which it refers to.

And comments should not just restate what the code is not doing, that is pretty clear. They should rather say why the code is there (e.g. gets rid of warning from composer run: text of the warning)
