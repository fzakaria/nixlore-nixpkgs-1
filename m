From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testBuildFailure': init
Date: Wed, 26 Feb 2025 18:27:58 +0000
Message-ID: <383511.rc1972131497@nixpkgs.nixlore.dev>
In-Reply-To: <383511.patch.33c162c09027@nixpkgs.nixlore.dev>
References: <383511@nixpkgs.nixlore.dev> <383511.patch.33c162c09027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383511#discussion_r1972131497
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testBuildFailurePrime/default.nix b/pkgs/build-support/testers/testBuildFailurePrime/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      expectedBuilderExitCode ? 1,
> +      expectedBuilderLogEntries ? [ ],
> +      script ? "",
> +    }:
> +    let
> +      failed = testBuildFailure drv;
> +    in
> +    stdenvNoCC.mkDerivation {

Yeah, I'm pretty sure that `lib.extendMkDerivation` is what you want.
