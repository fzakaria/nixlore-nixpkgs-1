From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vxi11: drop nose dependency
Date: Fri, 26 Jul 2024 16:26:55 +0000
Message-ID: <329994.rc1693322915@nixpkgs.nixlore.dev>
In-Reply-To: <329994.patch.67e13a134c47@nixpkgs.nixlore.dev>
References: <329994@nixpkgs.nixlore.dev> <329994.patch.67e13a134c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329994#discussion_r1693322915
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

URLs like this aren’t stable. This should ideally be `fetchpatch2 { url = "https://github.com/python-ivi/python-vxi11/commit/<hash>.patch?full_index=1"; … }` for each commit, but if that’s too onerous then it might be best to vendor this PR’s patch as a file instead. (In that case, please do leave a link to the PR in a comment.)
