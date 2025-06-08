From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Sun, 08 Jun 2025 16:29:46 +0000
Message-ID: <384974.rc2134761413@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r2134761413
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +      owner = "Radarr";
> +      repo = "Radarr";
> +      tag = "v${version}";
> +      hash = "sha256-Pzdkm9oxPJRdzdCjRC22XgLBS5ffBY5u9m2QwkoZzOM=";
> +    };
> +    patches =
> +      [
> +        ./nuget-config.patch

I think doing the move as a postPatch script instead of applying it as a patch file is easier to understand, i.e.

```
postPatch = ''
  mv src/NuGet.config NuGet.Config
'';
```
