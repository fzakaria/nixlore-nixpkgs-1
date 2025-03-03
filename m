From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-revise: macOS: Skip failing GPG test
Date: Mon, 03 Mar 2025 17:16:36 +0000
Message-ID: <385865.rc1977889436@nixpkgs.nixlore.dev>
In-Reply-To: <385865.patch.b5ab55f25640@nixpkgs.nixlore.dev>
References: <385865@nixpkgs.nixlore.dev> <385865.patch.b5ab55f25640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385865#discussion_r1977889436
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
> @@ -23,10 +24,18 @@ buildPythonPackage rec {
> [...]
> -    gnupg
> -    pytestCheckHook
> +  nativeCheckInputs =
> +    [
> +      git
> +      pytestCheckHook
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [

inverted conditional!
