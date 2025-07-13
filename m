From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rollo-x1038: init at 1.8.4
Date: Sun, 13 Jul 2025 16:48:08 +0000
Message-ID: <424852.rc2203462941@nixpkgs.nixlore.dev>
In-Reply-To: <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
References: <424852@nixpkgs.nixlore.dev> <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424852#discussion_r2203462941
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-x1038/package.nix b/pkgs/by-name/ro/rollo-x1038/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "rollo-x1038";
> +  version = "1.8.4";
> +  src = fetchTarball {
> +    url = "https://rollo-main.b-cdn.net/driver-dl/linux/rollo-cups-driver-1.8.4.tar.gz";
> +    sha256 = "sha256:0x8dd6wj5n974k3vb3iir61dd46ag13zj7s9dhgv722cky7v57h4";

```suggestion
    hash = "";
```
1. `hash` is preferred over type-specific fields
2. you'll need to regenerate hash (hint: you `nix-build` the package, see the hash mismatch error and copy the second one into the file)
