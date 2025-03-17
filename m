From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: update 3.14.1 -> 3.17.0 and fix test
Date: Mon, 17 Mar 2025 10:47:37 +0000
Message-ID: <390097.rc1998472221@nixpkgs.nixlore.dev>
In-Reply-To: <390097.rc1998405957@nixpkgs.nixlore.dev>
References: <390097@nixpkgs.nixlore.dev> <390097.rc1998405957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390097#discussion_r1998472221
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

If you add `nativeInstallCheckInputs = [ versionCheckHook ];`, `versionCheckProgramArg = "-V";` and `doInstallCheck = true;` it will do exactly that.

The "downside" is that a failing `sonarlint-ls -V` would fail the build. But in my opinion that would be better than shipping a broken package to users.
