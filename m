From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Sun, 22 Oct 2023 16:41:38 +0000
Message-ID: <262401.rc1367934841@nixpkgs.nixlore.dev>
In-Reply-To: <262401.r1691460942@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev> <262401.r1691460942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#discussion_r1367934841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,102 @@
> [...]
> -    description = "A small, fast, portable implementation of TLS/SSL for embedded devices";
> -    homepage = "https://www.wolfssl.com/";
> -    changelog = "https://github.com/wolfSSL/wolfssl/releases/tag/v${version}-stable";
> -    platforms = platforms.all;
> -    license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ fab ];
> +  wolfssl = buildWolfSSL {
> +    # Almost same as Debian but for now using "all" instead of "distro" to ensure options.h gets installed

I am not sure why this matters to us that it is the same as debian.
