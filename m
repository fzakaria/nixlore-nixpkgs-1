From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all-bindings: init at version 3.2.1
Date: Fri, 13 Sep 2024 08:45:45 +0000
Message-ID: <340717.rc1758453756@nixpkgs.nixlore.dev>
In-Reply-To: <340717.rc1758213496@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev> <340717.rc1758213496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717#discussion_r1758453756
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all-bindings/default.nix b/pkgs/development/python-modules/gpt4all-bindings/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +buildPythonPackage {
> +  pname = "gpt4all-bindings";
> +  inherit (basepkg) src version;
> +  sourceRoot = "${basepkg.src.name}/gpt4all-bindings/python";
> +  pyproject = false;
> +
> +  patches = [ ./setup_fixup.patch ];
> +  disabled = pythonOlder "3.12";

I have a build failure on python older than 3.12, some syntax error somewhere in their code.
I'm not sure where it comes from yet, it may simply be that they write code for 3.12 and forgot to bump the requirement in `setup.py`.
