From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] munge: Fix installation paths
Date: Thu, 13 Jun 2024 11:26:42 +0000
Message-ID: <319401.rc1638047637@nixpkgs.nixlore.dev>
In-Reply-To: <319401.patch.2660d70e024f@nixpkgs.nixlore.dev>
References: <319401@nixpkgs.nixlore.dev> <319401.patch.2660d70e024f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319401#discussion_r1638047637
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/munge/default.nix b/pkgs/tools/security/munge/default.nix
> @@ -1,42 +1,73 @@
> [...]
> +    "--with-sysconfigdir=/etc/default"
> +
> +    # Install data to proper directories
> +    "--with-pkgconfigdir=${placeholder "out"}/lib/pkgconfig"
> +    "--with-systemdunitdir=${placeholder "out"}/lib/systemd/system"
> +
> +    # Cross-compilation fixes
>      "--with-libgcrypt-prefix=${libgcrypt.dev}"

```suggestion
    "--with-libgcrypt-prefix=${lib.getDev libgcrypt}"
```
