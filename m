From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescm: init at 1.8.2
Date: Sun, 18 Feb 2024 21:58:32 +0000
Message-ID: <284235.rc1493856047@nixpkgs.nixlore.dev>
In-Reply-To: <284235.rc1493400463@nixpkgs.nixlore.dev>
References: <284235@nixpkgs.nixlore.dev> <284235.rc1493400463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284235#discussion_r1493856047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      cp -r node_modules/ $out/share/${pname}
> +      mkdir -p $out/bin
> +      ln -s $out/share/${pname}/node_modules/.bin/purescm $out/bin
> +
> +    '';
> +
> +    passthru.tests = if lib.versionOlder "1.0.1" version then { } else {
> +      version = testers.testVersion { inherit package; };

see https://github.com/NixOS/nixpkgs/blob/cac03116a08561c8b9f8ae040918f28d4fb81483/doc/languages-frameworks/pkg-config.section.md#writing-packages-providing-pkg-config-modules-pkg-config-writing-packages as an example
