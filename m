From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rastertoezpl: init at 1.1.12
Date: Sat, 25 Jan 2025 08:42:27 +0000
Message-ID: <376411.rc1929504015@nixpkgs.nixlore.dev>
In-Reply-To: <376411.patch.d65ff67488a7@nixpkgs.nixlore.dev>
References: <376411@nixpkgs.nixlore.dev> <376411.patch.d65ff67488a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376411#discussion_r1929504015
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rastertoezpl/package.nix b/pkgs/by-name/ra/rastertoezpl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/lib/cups/filter
> +    ln -s $out/libexec/rastertoezpl/rastertoezpl $out/lib/cups/filter/rastertoezpl
> +  '';
> +
> +  meta = {
> +    description = "CUPS driver for GODEX printers";
> +    homepage = "https://www.godexintl.com/downloads";
> +    license = lib.licenses.gpl2;

Licenses like `gpl2` are deprecated as it's not clear if they *include* or *exclude* newer versions, see https://github.com/NixOS/nixpkgs/pull/107417 .  Please replace this with `gpl2Plus` which seems to be right choice from looking into the source tarball.
