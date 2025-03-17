From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: update 3.14.1 -> 3.17.0 and fix test
Date: Mon, 17 Mar 2025 11:16:53 +0000
Message-ID: <390097.rc1998517067@nixpkgs.nixlore.dev>
In-Reply-To: <390097.rc1998405957@nixpkgs.nixlore.dev>
References: <390097@nixpkgs.nixlore.dev> <390097.rc1998405957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390097#discussion_r1998517067
X-GitHub-Login: tricktron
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

@FliegendeWurst But is the `versionCheckHook` not run during the preInstallPhase and thus it is _only_ checking the upstream binary?

I don't want to test the raw upstream binary, that is their job. I want to test if I correctly wrapped and linked it with nixpkgs. 

I know that the `testers.testVersion` is not run during the build but only by the update script and I am fine with that.
