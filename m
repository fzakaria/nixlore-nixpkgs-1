From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioopenssl: disable failing network tests
Date: Thu, 15 May 2025 21:59:56 +0000
Message-ID: <406044.rc2092017140@nixpkgs.nixlore.dev>
In-Reply-To: <406044.rc2091561587@nixpkgs.nixlore.dev>
References: <406044@nixpkgs.nixlore.dev> <406044.rc2091561587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406044#discussion_r2092017140
X-GitHub-Login: dotlambda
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

I still get PermissionError: [Errno 1] Operation not permitted on the community builder. So I guess I take back what I said earlier. It should probably be buildable with `sandbox=relaxed`?
