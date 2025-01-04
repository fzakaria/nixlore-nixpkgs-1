From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyliblo: Fix build
Date: Sat, 04 Jan 2025 21:59:56 +0000
Message-ID: <370735.rc1903158929@nixpkgs.nixlore.dev>
In-Reply-To: <370735.rc1902940765@nixpkgs.nixlore.dev>
References: <370735@nixpkgs.nixlore.dev> <370735.rc1902940765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370735#discussion_r1903158929
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo/default.nix b/pkgs/development/python-modules/pyliblo/default.nix
> @@ -23,6 +23,11 @@ buildPythonPackage rec {
>        url = "https://git.alpinelinux.org/aports/plain/community/py3-pyliblo/py3.11.patch?id=a7e1eca5533657ddd7e37c43e67e8126e3447258";
>        hash = "sha256-4yCWNQaE/9FHGTVuvNEimBNuViWZ9aSJMcpTOP0fnM0=";
>      })
> +    # Fix compile error due to  incompatible pointer type 'lo_blob_dataptr'
> +    (fetchurl {
> +      url = "https://github.com/s0600204/pyliblo/commit/ebbb255d6a73384ec2560047eab236660d4589db.patch";

Alright, I have done some testing. Here is a commit from a [deleted fork (web archive)](https://web.archive.org/web/20250104215502/https://github.com/FliegendeWurst/cpr/commit/77fe6031188cf054aba791608c1a8db19c1a24fa).

It seems that the commit stays around https://github.com/libcpr/cpr/commit/77fe6031188cf054aba791608c1a8db19c1a24fa
