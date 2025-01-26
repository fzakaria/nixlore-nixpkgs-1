From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.altair: 5.4.1 -> 5.5.0, disable flaky tests
Date: Sun, 26 Jan 2025 00:01:07 +0000
Message-ID: <371464.rc1929629776@nixpkgs.nixlore.dev>
In-Reply-To: <371464.patch.987ccd5387f6@nixpkgs.nixlore.dev>
References: <371464@nixpkgs.nixlore.dev> <371464.patch.987ccd5387f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371464#discussion_r1929629776
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -22,7 +22,7 @@
>  
>  buildPythonPackage rec {
>    pname = "altair";
> -  version = "5.4.1";
> +  version = "5.5.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

3.8 support was dropped in this version. See https://github.com/vega/altair/releases/tag/v5.5.0

So this should probably be `pythonOlder "3.9"`? That said, I am not sure there's a reason to have this attribute set at all, since we only have `python39Packages` and up. Maybe remove it?
