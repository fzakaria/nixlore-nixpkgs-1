From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-restful: drop nose dependency
Date: Tue, 06 Aug 2024 05:10:13 +0000
Message-ID: <330876.rc1704916688@nixpkgs.nixlore.dev>
In-Reply-To: <330876.patch.821e00b1498b@nixpkgs.nixlore.dev>
References: <330876@nixpkgs.nixlore.dev> <330876.patch.821e00b1498b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330876#discussion_r1704916688
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-restful/default.nix b/pkgs/development/python-modules/flask-restful/default.nix
> @@ -30,7 +31,15 @@ buildPythonPackage rec {
> [...]
>    patches =
>      lib.optionals (lib.versionAtLeast werkzeug.version "2.1.0") [ ./werkzeug-2.1.0-compat.patch ]
> -    ++ lib.optionals (lib.versionAtLeast flask.version "3.0.0") [ ./flask-3.0-compat.patch ];
> +    ++ lib.optionals (lib.versionAtLeast flask.version "3.0.0") [ ./flask-3.0-compat.patch ]
> +    ++ [
> +      # replace use nose by pytest: https://github.com/flask-restful/flask-restful/pull/970
> +      (fetchpatch2 {
> +        url = "https://github.com/flask-restful/flask-restful/commit/6cc4b057e5450e0c84b3ee5f6f7a97e648a816d6.patch?full_index=1";

```suggestion
        url = "https://github.com/flask-restful/flask-restful/commit/6cc4b057e5450e0c84b3ee5f6f7a97e648a816d6.patch";
```
or is there a reason to use the full index? (If you decide to change this, please remember to change the `hash` as well)
