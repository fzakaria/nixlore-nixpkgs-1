From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Tue, 03 Jun 2025 19:18:12 +0000
Message-ID: <412768.rc2124717323@nixpkgs.nixlore.dev>
In-Reply-To: <412768.patch.0c8cc4c19c7c@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.patch.0c8cc4c19c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2124717323
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -709,7 +709,9 @@ let
>        );
>  
>      let
> -      envIsExportable = isAttrs env && !isDerivation env;
> +      mainProgram = env.mainProgram or meta.mainProgram or attrs.pname or null;

```suggestion
      mainProgram = meta.mainProgram or attrs.pname or null;
```

No derivation today sets `env.mainProgram`, and we don't want to have that as a different or higher-priority value than `meta.mainProgram`, I would think.
