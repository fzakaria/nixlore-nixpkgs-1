From: "fr33zing" <fr33zing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Tue, 12 Dec 2023 03:26:46 +0000
Message-ID: <273555.rc1423361061@nixpkgs.nixlore.dev>
In-Reply-To: <273555.rc1423260448@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev> <273555.rc1423260448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#discussion_r1423361061
X-GitHub-Login: fr33zing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/generic.nix b/pkgs/applications/graphics/freecad/generic.nix
> @@ -0,0 +1,175 @@
> [...]
> +    # the above PYTHONPATH patch. Previously the patch used above changed
> +    # the `PyConfig_InitIsolatedConfig` to `PyConfig_InitPythonConfig`,
> +    # which caused the built-in interpreter to attempt (and fail) to doubly
> +    # parse argv. This should catch if that ever regresses and also ensures
> +    # that PYTHONPATH is still respected enough for the FreeCAD console to
> +    # successfully run and check that it was included in `sys.path`.
> +    python-path =
> +      runCommand "freecad-test-console" { nativeBuildInputs = [ freecad ]; } ''

Good catch. freecad-linkbranch doesn't pass the test so I've got to look into that and make a new patch. I'll modify the big comment above the test too.
