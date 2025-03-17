From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: update 3.14.1 -> 3.17.0 and fix test
Date: Mon, 17 Mar 2025 11:19:28 +0000
Message-ID: <390097.rc1998520754@nixpkgs.nixlore.dev>
In-Reply-To: <390097.rc1998405957@nixpkgs.nixlore.dev>
References: <390097@nixpkgs.nixlore.dev> <390097.rc1998405957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390097#discussion_r1998520754
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
> @@ -65,11 +59,11 @@ maven.buildMavenPackage rec {
> [...]
> -        ${sonarlint-ls}/bin/sonarlint-ls > $out
> -        cat $out | grep "SonarLint backend started"
> -      '';
> +
> +    tests.version = testers.testVersion {
> +      package = sonarlint-ls;
> +      command = "sonarlint-ls -V";
> +      version = builtins.substring 0 4 version;

The hook runs during installCheck, after install.
To override the expected version I would suggest `preVersionCheck = "export version=${lib.versions.majorMinor version}";`
