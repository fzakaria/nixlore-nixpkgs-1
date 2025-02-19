From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Wed, 19 Feb 2025 14:50:50 +0000
Message-ID: <382774.rc1961827277@nixpkgs.nixlore.dev>
In-Reply-To: <382774.rc1958260955@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.rc1958260955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1961827277
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  passthru = {
> +    tests = {

It is completely up to their judgment which specs and behaviors should be tested. 

If package maintainers should always monitor and track the testing changes, it seems costly to me.

Thus, I hope adding some essential tests will reduce the reviewing tasks for the package maintainer.
However, I have much less experience in the role of a package maintainer. I will remove these package-side tests if they are unfit for our workflow. :bow:
