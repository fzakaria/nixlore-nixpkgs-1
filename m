From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modprobed-db: init at 2.46
Date: Sat, 13 Jan 2024 23:24:32 +0000
Message-ID: <280831.rc1451620448@nixpkgs.nixlore.dev>
In-Reply-To: <280831.patch.08c9ea860679@nixpkgs.nixlore.dev>
References: <280831@nixpkgs.nixlore.dev> <280831.patch.08c9ea860679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280831#discussion_r1451620448
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modprobed-db/package.nix b/pkgs/by-name/mo/modprobed-db/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +  buildInputs = [ kmod libevdev bash ];
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX="

Why not

```suggestion
    "PREFIX=$(out)"
```

?
