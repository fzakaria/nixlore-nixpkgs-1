From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioopenssl: disable failing network tests
Date: Thu, 15 May 2025 22:04:20 +0000
Message-ID: <406044.rc2092021459@nixpkgs.nixlore.dev>
In-Reply-To: <406044.rc2091561587@nixpkgs.nixlore.dev>
References: <406044@nixpkgs.nixlore.dev> <406044.rc2091561587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406044#discussion_r2092021459
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
> @@ -19,12 +26,36 @@ buildPythonPackage rec {
> [...]
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  disabledTests = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
> +    # address already in use
> +    "test_renegotiate"
> +
> +    # network access (fails in sandbox)

I'm getting the same failures with `sandbox=relaxed` on my machine. 

I think it's just time to disable tests on Darwin.
