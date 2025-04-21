From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: use finalAttrs and fix version overriding
Date: Mon, 21 Apr 2025 19:10:09 +0000
Message-ID: <400457.rc2052877845@nixpkgs.nixlore.dev>
In-Reply-To: <400457.patch.a31997af3b60@nixpkgs.nixlore.dev>
References: <400457@nixpkgs.nixlore.dev> <400457.patch.a31997af3b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400457#discussion_r2052877845
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -184,7 +177,7 @@ goBuild {
>    # replace inaccurate version number with actual release version
>    postPatch = ''
>      substituteInPlace version/version.go \
> -      --replace-fail 0.0.0 '${version}'
> +      --replace-fail 0.0.0 "$version"

```suggestion
      --replace-fail 0.0.0 '${finalAttrs.version}'
```
