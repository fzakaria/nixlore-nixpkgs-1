From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 06 Mar 2025 06:50:50 +0000
Message-ID: <329213.rc1982787527@nixpkgs.nixlore.dev>
In-Reply-To: <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1982787527
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-com/generic.nix b/pkgs/by-name/op/openfoam-com/generic.nix
> @@ -0,0 +1,270 @@
> [...]
> +
> +      substituteInPlace $out/bin/foamTestTutorial \
> +        --replace-fail "cp -f" "cp -f --no-preserve=mode" \
> +        --replace-fail "cp -r \"\$FOAM_TUTORIALS/\$testdir\"/* \"\$TESTDIR\"/" " \
> +          cp -r --no-preserve=mode \"\$FOAM_TUTORIALS/\$testdir\"/* \"\$TESTDIR\"/;
> +          find \"\$FOAM_TUTORIALS/\$testdir\"/ -type f -executable | while read -r file; do \
> +              chmod +x \"\$TESTDIR\"/\"\''${file#\"\$FOAM_TUTORIALS/\$testdir\"/}\"; \
> +          done \

can we do substituteInPlace in patchPhase with a patchfile
