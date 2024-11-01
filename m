From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] PHP packages & extensions ZHF
Date: Fri, 01 Nov 2024 18:18:54 +0000
Message-ID: <352945.rc1826152907@nixpkgs.nixlore.dev>
In-Reply-To: <352945.patch.11c20b26cccb@nixpkgs.nixlore.dev>
References: <352945@nixpkgs.nixlore.dev> <352945.patch.11c20b26cccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352945#discussion_r1826152907
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -663,7 +663,7 @@ in {
>            # Some tests are causing issues in the Darwin sandbox with issues
>            # such as
>            #   Unknown: php_network_getaddresses: getaddrinfo for localhost failed: nodename nor servname provided
> -          doCheck = !stdenv.hostPlatform.isDarwin;
> +          doCheck = !stdenv.hostPlatform.isDarwin && lib.versionOlder php.version "8.4";

See the commit message for the rationale. If somebody has a better solution, I'm all for it.
