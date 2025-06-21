From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Sat, 21 Jun 2025 22:13:30 +0000
Message-ID: <418848.rc2160167886@nixpkgs.nixlore.dev>
In-Reply-To: <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2160167886
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    # setup udev rules
> +    mkdir -p $out/etc/udev/rules.d
> +    cp assets/linux/50-companion-desktop.rules $out/etc/udev/rules.d/
> +
> +    mkdir -p $out/share/bitfocus-companion
> +    cp -r * $out/share/bitfocus-companion/
> +
> +    makeWrapper ${nodejs}/bin/node $out/bin/bitfocus-companion \

```suggestion
    makeWrapper ${lib.getExe nodejs} $out/bin/bitfocus-companion \
```
