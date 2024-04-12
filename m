From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix cross compilation
Date: Fri, 12 Apr 2024 16:41:35 +0000
Message-ID: <299031.rc1562825042@nixpkgs.nixlore.dev>
In-Reply-To: <299031.rc1562451702@nixpkgs.nixlore.dev>
References: <299031@nixpkgs.nixlore.dev> <299031.rc1562451702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299031#discussion_r1562825042
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -123,6 +123,12 @@ buildPythonPackage rec {
>      "test_partialfunction"
>    ];
>  
> +  disabledTestPaths = [

There are multiple tests that all break occasionally, listing them manually will possible add regressions in the future because they don't seem to always break.
