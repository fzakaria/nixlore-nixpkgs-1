From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modprobed-db: init at 2.46
Date: Sun, 14 Jan 2024 00:03:56 +0000
Message-ID: <280831.rc1451628855@nixpkgs.nixlore.dev>
In-Reply-To: <280831.patch.08c9ea860679@nixpkgs.nixlore.dev>
References: <280831@nixpkgs.nixlore.dev> <280831.patch.08c9ea860679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280831#discussion_r1451628855
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modprobed-db/package.nix b/pkgs/by-name/mo/modprobed-db/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  strictDeps = true;
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +  buildInputs = [ kmod libevdev bash ];
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX=$(out)"
> +    "INITDIR_SYSTEMD=/lib/systemd/user"

```suggestion
    "INITDIR_SYSTEMD=$(out)/lib/systemd/user"
```
