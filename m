From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/h2o:_disable_OCSP_stapling_w/_Let?= =?utf-8?q?=E2=80=99s_Encrypt_(support_sunset)?=
Date: Fri, 28 Mar 2025 15:10:20 +0000
Message-ID: <393765.rc2018860054@nixpkgs.nixlore.dev>
In-Reply-To: <393765.rc2018842521@nixpkgs.nixlore.dev>
References: <393765@nixpkgs.nixlore.dev> <393765.rc2018842521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393765#discussion_r2018860054
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -171,19 +171,24 @@ let
> [...]
> -                    cipher-preference = "server";
> -                    "cipher-suite-tls1.3" = recs.ciphersuites;
> -                  }
> -                  // lib.optionalAttrs (recs.ciphers.openssl != [ ]) {
> -                    cipher-suite = lib.concatStringsSep ":" recs.ciphers.openssl;
> +                # See: https://letsencrypt.org/2024/12/05/ending-ocsp/
> +                tlsRecAttrs =
> +                  lib.optionalAttrs (builtins.elem names.cert certNames.all) {

Per our discussion on matrix. How would you feel about moving the link you added above to a comment here:

```suggestion
                  # # If we're using ACME to get the cert, disable OCSP: https://letsencrypt.org/2024/12/05/ending-ocsp/
                  lib.optionalAttrs (builtins.elem names.cert certNames.all) {
```
