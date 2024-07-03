From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: implement `passthru.updateScript`
Date: Wed, 03 Jul 2024 12:13:15 +0000
Message-ID: <324302.rc1664091724@nixpkgs.nixlore.dev>
In-Reply-To: <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
References: <324302@nixpkgs.nixlore.dev> <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324302#discussion_r1664091724
X-GitHub-Login: SuperSandro2000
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

```suggestion
      inherit (source) npmDepsHash;
```
