From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Sat, 02 Mar 2024 00:17:52 +0000
Message-ID: <291346.rc1509724565@nixpkgs.nixlore.dev>
In-Reply-To: <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev> <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#discussion_r1509724565
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +stdenv.mkDerivation (
> +  finalAttrs: {
> +    pname = "silverbullet";
> +    version = "0.7.3";
> +
> +    src = fetchurl {
> +      url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/${finalAttrs.pname}.js";

```suggestion
      url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/silverbullet.js";
```

interpolating `finalAttrs.pname` can cause issues when overriding the package name.
