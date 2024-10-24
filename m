From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] STC: init at 4.2
Date: Thu, 24 Oct 2024 01:24:17 +0000
Message-ID: <323686.rc1814092205@nixpkgs.nixlore.dev>
In-Reply-To: <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
References: <323686@nixpkgs.nixlore.dev> <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323686#discussion_r1814092205
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/STC/package.nix b/pkgs/by-name/st/STC/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      mkdir -p $dev/lib/pkgconfig
> +
> +      cp -rf $src/include $out
> +
> +      cp ${pc.file} $dev/lib/pkgconfig/${pc.name}
> +
> +      substituteInPlace $dev/lib/pkgconfig/${pc.name} \
> +          --replace-fail '@PREFIX@' $out

`substituteAllInPlace` is better
