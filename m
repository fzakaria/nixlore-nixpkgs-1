From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duplicity: 0.8.23 -> 2.2.3
Date: Wed, 27 Mar 2024 16:06:14 +0000
Message-ID: <299405.rc1541409404@nixpkgs.nixlore.dev>
In-Reply-To: <299405.rc1540570421@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev> <299405.rc1540570421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405#discussion_r1541409404
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -80,51 +82,50 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  #
> -  # > OSError: out of pty devices
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = true;
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = self;

That test can't be done in the same way since `bin/duplicity` has been removed upstream.  It would have to do something like `duplicity/__main__.py --version`, or be moved to `installCheckPhase`.

I'm not a fan of those options because I think the real value in the test is verifying that the application works from outside the build environment.

I'm not opposed to removing it, but I would like to add some more tests in the future, at which point I'd have to deal with the test package reference anyway.
