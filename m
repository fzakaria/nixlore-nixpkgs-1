From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Wed, 26 Mar 2025 17:46:17 +0000
Message-ID: <389933.rc2014722042@nixpkgs.nixlore.dev>
In-Reply-To: <389933.patch.eebe42d6ba0b@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.patch.eebe42d6ba0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r2014722042
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  version = "0.1.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "waycrate";
> +    repo = "xdg-desktop-portal-luminous";
> +    tag = "0.1.8";
> +    hash = "sha256-7i6+arKWubziDmy07FocDDiJdOWAszhO7yOOI1iPfds=";
> +  };

Fix `tag` and optionally use `finalAttrs` instead of `rec` as it makes overriding easier

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "xdg-desktop-portal-luminous";
  version = "0.1.8";

  src = fetchFromGitHub {
    owner = "waycrate";
    repo = "xdg-desktop-portal-luminous";
    tag = "v${finalAttrs.version}";
    hash = "sha256-7i6+arKWubziDmy07FocDDiJdOWAszhO7yOOI1iPfds=";
  };
```
