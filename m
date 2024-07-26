From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vxi11: drop nose dependency
Date: Fri, 26 Jul 2024 22:56:20 +0000
Message-ID: <329994.rc1693671186@nixpkgs.nixlore.dev>
In-Reply-To: <329994.rc1693322915@nixpkgs.nixlore.dev>
References: <329994@nixpkgs.nixlore.dev> <329994.rc1693322915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329994#discussion_r1693671186
X-GitHub-Login: Sigmanificient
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

Well applying 2nd patch causes to fail:
```
error: builder for '/nix/store/qz3h57h2075vg9vrsbp19qf0m172x731-python3.12-python-vxi11-0.9.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: patchPhase
       > applying patch /nix/store/wckh73xcab2h9676i43ds58a5g9d17p0-a8ad324d645d6f7215f207f2cc2988dc49859698.patch
       > patching file tests/test_vxi11.py
       > applying patch /nix/store/hxdp0j638l5f5s68151l597w4zyi40yc-eabc4de210912242293f1417bed97619e14520e2.patch
       > patching file tests/test_vxi11.py
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file tests/test_vxi11.py.rej
       > patching file vxi11/vxi11.py
```
But only the first is technically needed
