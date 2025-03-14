From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:01:02 +0000
Message-ID: <380691.rc1995639399@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2685663052@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2685663052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1995639399
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/parse-generated.nix b/pkgs/applications/editors/vim/plugins/parse-generated.nix
> @@ -0,0 +1,38 @@
> [...]
> +      {
> +        hydraPlatforms = [ ];
> +      }
> +      // lib.optionalAttrs (description != null) { inherit description; }
> +      // lib.optionalAttrs (homepage != null) { inherit homepage; }
> +      // parseLicense license;
> +  }
> +) (builtins.fromJSON (builtins.readFile ./generated.json))

```suggestion
) (lib.importJSON ./generated.json)
```
