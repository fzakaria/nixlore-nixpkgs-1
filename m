From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add missing dependencies
Date: Mon, 10 Mar 2025 18:46:00 +0000
Message-ID: <388678.rc1987840277@nixpkgs.nixlore.dev>
In-Reply-To: <388678.rc1987674105@nixpkgs.nixlore.dev>
References: <388678@nixpkgs.nixlore.dev> <388678.rc1987674105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388678#discussion_r1987840277
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -61,6 +76,9 @@ stdenv.mkDerivation rec {
>        libcap
>        inotify-tools
>      ]
> +    ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) libtirpc
> +    ++ lib.optional (stdenv.hostPlatform.isLinux && withApparmor) libapparmor

Thanks, fixed.
