From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Mon, 10 Jun 2024 11:11:54 +0000
Message-ID: <307459.rc1633070492@nixpkgs.nixlore.dev>
In-Reply-To: <307459.patch.bf3e0af6baff@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.patch.bf3e0af6baff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1633070492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/extensions/freshrss-utils.nix b/pkgs/servers/web-apps/freshrss/extensions/freshrss-utils.nix
> @@ -0,0 +1,47 @@
> [...]
> +    , dontPatchELF ? true
> +    , dontStrip ? true
> +    , nativeBuildInputs ? [ ]
> +    , passthru ? { }
> +    , sourceRoot ? "source"
> +    , ...
> +    }:
> +    stdenv.mkDerivation ((removeAttrs a [ "FreshRssExtUniqueId" ]) // {

```suggestion
    stdenv.mkDerivation ((removeAttrs args [ "FreshRssExtUniqueId" ]) // {
```
