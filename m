From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: add missing dependency setuptools
Date: Sun, 24 Dec 2023 19:04:07 +0000
Message-ID: <275980.rc1435868922@nixpkgs.nixlore.dev>
In-Reply-To: <275980.rc1434849456@nixpkgs.nixlore.dev>
References: <275980@nixpkgs.nixlore.dev> <275980.rc1434849456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275980#discussion_r1435868922
X-GitHub-Login: Atemu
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

Please do this. `TMPDIR` is not always /tmp.
