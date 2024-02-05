From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Mon, 05 Feb 2024 06:32:09 +0000
Message-ID: <286380.rc1477722551@nixpkgs.nixlore.dev>
In-Reply-To: <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1477722551
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,50 +1,63 @@
> [...]
> -  env.ICON = fetchurl {
> -    url = "https://atlauncher.com/assets/images/logo.svg";
> -    hash = "sha256-XoqpsgLmkpa2SdjZvPkgg6BUJulIBIeu6mBsJJCixfo=";
> -  };
> +  src-meta-dir = "${srcs.source}/packaging/linux/_common";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
  packagingDir = "${finalAttrs.src}/packaging/linux/_common";
```
