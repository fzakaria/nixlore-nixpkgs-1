From: "SEbbaDK" <SEbbaDK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashfocus: Add missing procps dependency
Date: Wed, 30 Oct 2024 11:53:07 +0000
Message-ID: <341358.rc1822460185@nixpkgs.nixlore.dev>
In-Reply-To: <341358.rc1756934224@nixpkgs.nixlore.dev>
References: <341358@nixpkgs.nixlore.dev> <341358.rc1756934224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341358#discussion_r1822460185
X-GitHub-Login: SEbbaDK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/flashfocus/default.nix b/pkgs/misc/flashfocus/default.nix
> @@ -18,6 +18,7 @@ python3Packages.buildPythonApplication rec {
>  
>    nativeBuildInputs = with python3Packages; [
>      setuptools
> +    procps

Right, i was using `buildInputs` locally, but i moved it to `propagatedBuildInputs` where it is put in the path of the program when run. I'd prefer that to patching the python code.
