From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 23 Jun 2025 00:21:30 +0000
Message-ID: <415184.rc2160543741@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.0fa084b39071@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.0fa084b39071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2160543741
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkgl/package.nix b/pkgs/by-name/tk/tkgl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --replace "install: all install-binaries install-libraries install-doc" \
> +                 "install: all install-binaries"
> +  '';
> +
> +  preConfigure = "autoconf";
> +
> +  configureFlags = [
> +    "--with-tcl=${tcl}/lib"

```suggestion
    "--with-tcl=${lib.getLib tcl}/lib"
```
