From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urwid: fix build on Darwin
Date: Sat, 12 Oct 2024 07:26:59 +0000
Message-ID: <347443.rc1797624688@nixpkgs.nixlore.dev>
In-Reply-To: <347443.patch.f01b0b546874@nixpkgs.nixlore.dev>
References: <347443@nixpkgs.nixlore.dev> <347443.patch.f01b0b546874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347443#discussion_r1797624688
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
> @@ -68,6 +68,11 @@ buildPythonPackage rec {
>  
>    pytestFlagsArray = [ "tests" ];
>  
> +  disabledTests = [
> +    # Flaky tests
> +    "TwistedEventLoopTest"

If the test only fails on darwin then why not only disable it on that platform?
