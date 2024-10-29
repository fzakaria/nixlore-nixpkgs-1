From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Tue, 29 Oct 2024 19:43:41 +0000
Message-ID: <351919.rc1821437349@nixpkgs.nixlore.dev>
In-Reply-To: <351919.rc1821433382@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev> <351919.rc1821433382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#discussion_r1821437349
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -463,7 +463,7 @@ in {
>            buildInputs = [ uwimap openssl pam pcre2 libkrb5 ];
>            configureFlags = [ "--with-imap=${uwimap}" "--with-imap-ssl" "--with-kerberos" ];
>            # Using version from PECL on new PHP versions.
> -          enable = lib.versionOlder php.version "8.3";

Thanks for the insight. I’ve restored the logic using `lib.optionals` instead since it’s just this one package; let me know if you think that’s okay?
