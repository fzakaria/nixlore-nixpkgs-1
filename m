From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.enocean: remove enum-compat
Date: Sat, 15 Feb 2025 00:35:54 +0000
Message-ID: <382155.rc1956952810@nixpkgs.nixlore.dev>
In-Reply-To: <382155.rc1956951119@nixpkgs.nixlore.dev>
References: <382155@nixpkgs.nixlore.dev> <382155.rc1956951119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382155#discussion_r1956952810
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enocean/default.nix b/pkgs/development/python-modules/enocean/default.nix
> @@ -32,20 +37,21 @@ buildPythonPackage rec {
> [...]
> -
>    pythonImportsCheck = [
>      "enocean.communicators"
>      "enocean.protocol.packet"
>      "enocean.utils"
>    ];
>  
> +  nativeCheckInputs = [ pytestCheckHook ];

Previous feedback on other PRs taught me to keep my arguments to `buildPythonPackage` in a certain order. It has no technical merit, but does mirror the "execution order" better.
