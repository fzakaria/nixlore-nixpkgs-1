From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Sun, 08 Sep 2024 04:37:42 +0000
Message-ID: <339228.rc1749071161@nixpkgs.nixlore.dev>
In-Reply-To: <339228.patch.de1fdc9fe0ed@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev> <339228.patch.de1fdc9fe0ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#discussion_r1749071161
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -374,6 +374,43 @@ mkPythonMetaPackage {
> [...]
> +  myPython = pkgs.python.override {
> +    self = myPython;
> +    packageOverrides = pyfinal: pyprev: {
> +      # An editable package with a script that loads our mutable location
> +      my-editable = pyfinal.mkPythonEditablePackage {
> +        pname = "my-editable";
> +        version = "0.1.0";
> +        root = "$REPO_ROOT/src"; # Use environment variable expansion at runtime

Even though `root` is required as an argument, it is difficult to understand what is intended in the documentation.
I think that the documentation should include your PR description.

> The editable root is passed as a string. Normally .pth files contains absolute paths to the mutable location. This isn't always ergonomic with Nix, so I have decided to expand environment variables at runtime.
This means that a shell hook setting up something like a $REPO_ROOT variable can be used as the relative package root.
