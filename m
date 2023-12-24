From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: add missing dependency setuptools
Date: Sun, 24 Dec 2023 22:45:46 +0000
Message-ID: <275980.rc1435887457@nixpkgs.nixlore.dev>
In-Reply-To: <275980.rc1434849456@nixpkgs.nixlore.dev>
References: <275980@nixpkgs.nixlore.dev> <275980.rc1434849456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275980#discussion_r1435887457
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -75,6 +76,15 @@ python3Packages.buildPythonApplication rec {
> [...]
> 
> +  passthru.tests.version = (testers.testVersion {
> +    package = backblaze-b2;
> +    command = "backblaze-b2 version --short";
> +  }).overrideAttrs (old: {
> +    # workaround the error: Permission denied: '/homeless-shelter'
> +    # backblaze-b2 fails to create a 'b2' directory under the XDG config path
> +    HOME = "/tmp";

good point

nix will use whatever value is in `TMPDIR` or `/tmp`
https://github.com/NixOS/nix/blob/2.19.2/src/libstore/build/local-derivation-goal.cc#L2099
