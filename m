From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.14.0 -> 20.15.0
Date: Sat, 22 Jun 2024 12:52:16 +0000
Message-ID: <321292.rc1649694383@nixpkgs.nixlore.dev>
In-Reply-To: <321292.patch.c1a9808e31ab@nixpkgs.nixlore.dev>
References: <321292@nixpkgs.nixlore.dev> <321292.patch.c1a9808e31ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321292#discussion_r1649694383
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -19,5 +19,16 @@ buildNodejs {
> [...]
> +    (fetchpatch2 {
> +      # Starting from OpenSSL 3.0.14, 3.1.6, 3.2.2, and 3.3.1, OpenSSL was fixed
> +      # to return an error reason string for bad/unknown application protocols.
> +      # 
> +      # This patch updates tests to handle both the old `ECONNRESET` error on older versions
> +      # of OpenSSL and the new `ERR_SSL_TLSV1_ALERT_NO_APPLICATION_PROTOCOL` on
> +      # newer versions of OpenSSL.
> +

```suggestion
```
