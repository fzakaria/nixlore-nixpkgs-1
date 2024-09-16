From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Mon, 16 Sep 2024 14:07:44 +0000
Message-ID: <338794.rc1761236739@nixpkgs.nixlore.dev>
In-Reply-To: <338794.rc1741540694@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.rc1741540694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1761236739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,344 @@
> [...]
> +    runHook preBuild
> +
> +    # https://github.com/onlyOFFICE/build_tools makes many assumptions,
> +    # so we do things 'manually' here...
> +
> +    substituteInPlace \
> +      Common/3dParty/icu/icu.pri \
> +      --replace-fail "ICU_MAJOR_VER = 58" "ICU_MAJOR_VER = 74"

> but icu is already evaluated - so I guess that should be pkgs.lib.versions.major ((builtins.parseDrvName pkgs.icu.name).version)? Or is there a better way?

That normally does not matter but icu does not set pname and version. Going to be fixed in #342317

We definitely do not want to reparse the drv name. That is hacky and can lead to incorrect results.
