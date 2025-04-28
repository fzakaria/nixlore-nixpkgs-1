From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: avoid using unreadable inherited certificate bundle
Date: Mon, 28 Apr 2025 14:54:52 +0000
Message-ID: <401942.rc2063848644@nixpkgs.nixlore.dev>
In-Reply-To: <401942.patch.d3900130913d@nixpkgs.nixlore.dev>
References: <401942@nixpkgs.nixlore.dev> <401942.patch.d3900130913d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401942#discussion_r2063848644
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cacert/setup-hook.sh b/pkgs/by-name/ca/cacert/setup-hook.sh
> @@ -1,4 +1,8 @@
>  export NIX_SSL_CERT_FILE="${NIX_SSL_CERT_FILE:-@out@/etc/ssl/certs/ca-bundle.crt}"
> +if test ! -r "$NIX_SSL_CERT_FILE" ]; then

This syntax seems weird.
Isn't it supposed to be `[ ! -r filename ]`?
Or `test ! -r filename`?
