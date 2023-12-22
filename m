From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: add missing dependency setuptools
Date: Fri, 22 Dec 2023 08:44:53 +0000
Message-ID: <275980.rc1434849456@nixpkgs.nixlore.dev>
In-Reply-To: <275980.patch.5ab79e192eee@nixpkgs.nixlore.dev>
References: <275980@nixpkgs.nixlore.dev> <275980.patch.5ab79e192eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275980#discussion_r1434849456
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

this works fine,also can be `$(mktemp -d)`
