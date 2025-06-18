From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Wed, 18 Jun 2025 10:59:25 +0000
Message-ID: <417048.rc2154308962@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2154308962
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/source/package.nix b/pkgs/by-name/jo/joplin-desktop/source/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +  inherit (releaseData) version;
> +
> +  passthru.updateScript = ./update.py;
> +
> +  src = fetchFromGitHub {
> +    owner = "laurent22";
> +    repo = "joplin";
> +    rev = "refs/tags/v${finalAttrs.version}";

I think this is simpler:

```suggestion
    tag = "v${finalAttrs.version}";
```
