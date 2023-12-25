From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: add missing dependency setuptools
Date: Mon, 25 Dec 2023 02:56:58 +0000
Message-ID: <275980.rc1435924269@nixpkgs.nixlore.dev>
In-Reply-To: <275980.rc1434849456@nixpkgs.nixlore.dev>
References: <275980@nixpkgs.nixlore.dev> <275980.rc1434849456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275980#discussion_r1435924269
X-GitHub-Login: linyinfeng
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

I changed this to `$(mktemp -d)` as suggested.
