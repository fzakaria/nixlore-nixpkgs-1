From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nanomq:_0.20.8_=E2=86=92_0.22.1?=
Date: Thu, 22 Aug 2024 22:49:36 +0000
Message-ID: <325328.rc1728013543@nixpkgs.nixlore.dev>
In-Reply-To: <325328.patch.36731fc64125@nixpkgs.nixlore.dev>
References: <325328@nixpkgs.nixlore.dev> <325328.patch.36731fc64125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325328#discussion_r1728013543
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanomq/package.nix b/pkgs/by-name/na/nanomq/package.nix
> @@ -62,24 +62,24 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # disabled by default - not 100% reliable and making nanomq depend on
>    # mosquitto would annoy people
>    doInstallCheck = false;
>    nativeInstallCheckInputs = [
>      mosquitto
>      netcat-gnu
> -    (python3.withPackages (ps: with ps; [ jinja2 requests paho-mqtt ]))

I think it should be added back:
```
> Running phase: installCheckPhase
> Traceback (most recent call last):
>   File "/build/source/.github/scripts/test.py", line 13, in <module>
>     from ws_test import ws_test
>   File "/build/source/.github/scripts/ws_test.py", line 3, in <module>
>     import paho.mqtt.client as mqtt
> ModuleNotFoundError: No module named 'paho'
```
