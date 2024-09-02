From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Mon, 02 Sep 2024 23:40:02 +0000
Message-ID: <326374.rc1741290716@nixpkgs.nixlore.dev>
In-Reply-To: <326374.rc1740155861@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.rc1740155861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r1741290716
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -41,16 +49,51 @@ let
> [...]
> +      runHook postInstall
> +    '';
> +
> +    desktopItems = [ desktopItem ];
> +  };
> +in
> +buildFHSEnv {
> +  name = pname;

Keep `name` it as it is. `buildFHSEnv` accepts a `version`.

```suggestion
  name = pname;
  inherit version;
```
