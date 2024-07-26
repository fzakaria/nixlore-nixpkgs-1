From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vxi11: drop nose dependency
Date: Fri, 26 Jul 2024 23:01:53 +0000
Message-ID: <329994.rc1693678901@nixpkgs.nixlore.dev>
In-Reply-To: <329994.rc1693322915@nixpkgs.nixlore.dev>
References: <329994@nixpkgs.nixlore.dev> <329994.rc1693322915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329994#discussion_r1693678901
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vxi11/default.nix b/pkgs/development/python-modules/vxi11/default.nix
> @@ -17,10 +18,14 @@ buildPythonPackage rec {
> [...]
>  
> -  nativeCheckInputs = [ nose ];
> -  checkPhase = ''
> -    nosetests
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/python-ivi/python-vxi11/pull/47.patch";

That’s because you’re applying the merge commit that contains both the previous commits in the PR. You want `00722b1b8810ac38bfb47e8c49437055b600dfff` and `a8ad324d645d6f7215f207f2cc2988dc49859698` (and preferably `fetchpatch2` / `?full_index=1`, but that’s not really important).
