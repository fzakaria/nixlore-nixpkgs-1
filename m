From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.grain: skip failing test
Date: Sat, 12 Dec 2026 12:59:48 +0000
Message-ID: <600757.rc4898593902@nixpkgs.nixlore.dev>
In-Reply-To: <600757.patch.26c385030110@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev> <600757.patch.26c385030110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757#discussion_r4898593902
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212125948.ToZBWOlEC85pMzPp9yL_CfJdMc1UcIUaLqFYtBv5Bw0@z>

> diff --git a/pkgs/development/python-modules/grain/default.nix b/pkgs/development/python-modules/grain/default.nix
> @@ -99,9 +99,12 @@ buildPythonPackage (finalAttrs: {
> [...]
>    ];
> +  # these tests should fail
>    disabledTests = [
> -    # AssertionError: no logs of level INFO or higher triggered on root
>      "test_execution_summary_with_no_logging"
> +    "test_message_is_kept"
> +    "test_prefix_is_part_of_message"
> +    "test_execution_summary_with_logging"

Nit, sort alphabetically
