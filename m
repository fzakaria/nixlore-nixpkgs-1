From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 14 Aug 2024 12:29:15 +0000
Message-ID: <323927.rc1716837970@nixpkgs.nixlore.dev>
In-Reply-To: <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1716837970
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypager/default.nix b/pkgs/development/python-modules/pypager/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pygments,
> +}:
> +
> +let
> +  pname = "pypager";
> +in
> +buildPythonPackage {
> +  inherit pname;

Please don't re-use `pname`.

`<something> = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
