From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-revise: macOS: Skip failing GPG test
Date: Mon, 03 Mar 2025 17:18:16 +0000
Message-ID: <385865.rc1977891634@nixpkgs.nixlore.dev>
In-Reply-To: <385865.rc1977889436@nixpkgs.nixlore.dev>
References: <385865@nixpkgs.nixlore.dev> <385865.rc1977889436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385865#discussion_r1977891634
X-GitHub-Login: 9999years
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

oops
