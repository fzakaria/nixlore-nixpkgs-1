From: "lk108" <lk108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Fri, 08 Mar 2024 14:18:29 +0000
Message-ID: <289642.rc1517775286@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1509059026@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1509059026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1517775286
X-GitHub-Login: lk108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    mkdir -p $out/bin
> +    mv $out/deltatouch $out/bin
> +    cp --no-preserve=mode ${libdeltachat}/lib/libdeltachat.so $out/lib/libdeltachat.so
> +    cp --no-preserve=mode ${quirc}/lib/libquirc.so.1.0 $out/lib/libquirc.so.1.2
> +  '';
> +
> +  qtWrapperArgs = [
> +    ''--set CLICKABLE_DESKTOP_MODE y'' # Hack to make sending/receiving messages work, we don't use clickable

Turns out that even after merging it into main, it's not needed anymore to set CLICKABLE_DESKTOP_MODE, so this part can be removed
