From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpb: init at 1.11.1
Date: Mon, 11 Nov 2024 14:03:53 +0000
Message-ID: <354821.rc1836721759@nixpkgs.nixlore.dev>
In-Reply-To: <354821.patch.312b6643afbd@nixpkgs.nixlore.dev>
References: <354821@nixpkgs.nixlore.dev> <354821.patch.312b6643afbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354821#discussion_r1836721759
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -132,6 +134,7 @@ buildPythonPackage rec {
>      # Generate a python test script
>      cat > test.py << EOF
>      import meep as mp
> +    import meep.mpb

If you are not using that module in the test script, it may be more clear to add `pythonImportsCheck = [ `meep.mpb` ];` instead of importing that one here.
