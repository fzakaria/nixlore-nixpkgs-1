From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] STC: init at 4.2
Date: Sat, 04 Jan 2025 17:23:16 +0000
Message-ID: <323686.rc1903128756@nixpkgs.nixlore.dev>
In-Reply-To: <323686.rc1814092205@nixpkgs.nixlore.dev>
References: <323686@nixpkgs.nixlore.dev> <323686.rc1814092205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323686#discussion_r1903128756
X-GitHub-Login: wolfgangwalther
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

Let's keep it without substituteAll, see #237216.
