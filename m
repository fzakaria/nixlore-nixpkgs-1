From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] munge: Fix installation paths
Date: Thu, 13 Jun 2024 13:11:50 +0000
Message-ID: <319401.rc1638192551@nixpkgs.nixlore.dev>
In-Reply-To: <319401.rc1638047637@nixpkgs.nixlore.dev>
References: <319401@nixpkgs.nixlore.dev> <319401.rc1638047637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319401#discussion_r1638192551
X-GitHub-Login: SomeoneSerge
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

+1 to `getDev`, but I'm not sure I understand what issue the comment refers to (even though I suspect I've seen it before)
