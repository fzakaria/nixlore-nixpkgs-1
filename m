From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: implement `passthru.updateScript`
Date: Wed, 03 Jul 2024 13:13:40 +0000
Message-ID: <324302.rc1664173188@nixpkgs.nixlore.dev>
In-Reply-To: <324302.rc1664091724@nixpkgs.nixlore.dev>
References: <324302@nixpkgs.nixlore.dev> <324302.rc1664091724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324302#discussion_r1664173188
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailpit/default.nix b/pkgs/servers/mail/mailpit/default.nix
> @@ -30,7 +33,7 @@ let
>  
>      npmDeps = fetchNpmDeps {
>        inherit src;
> -      hash = "sha256-5F68ia2V8mw4iPAjSoz0b8z1lplWtAg98BgDXYOmMKs=";
> +      hash = versions.npmDepsHash;

I think this wouldn't work, as we need the attribute key `hash`. With your change the key would be `npmDepsHash`.
