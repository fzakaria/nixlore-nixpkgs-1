From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nlpo3: init at 1.3.0
Date: Tue, 27 Aug 2024 13:54:01 +0000
Message-ID: <318279.rc1732901095@nixpkgs.nixlore.dev>
In-Reply-To: <318279.rc1725159107@nixpkgs.nixlore.dev>
References: <318279@nixpkgs.nixlore.dev> <318279.rc1725159107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318279#discussion_r1732901095
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nlpo3";
> +  version = "1.3.0";
> +  pyproject = true;
> +
> +  disabled = pythonAtLeast "3.12";

@natsukium I think this can be fixed by updating the nlpo3's lockfile.

Upstream seems to be inactive, but we can try to upstream this change, and maybe *temporarily* merge this PR as is.

Or the updated Cargo.lock can probably be copied to nixpkgs, but I'm not sure if that's a good idea. It may also require some changes to the nlpo3 code.

What do you think about this?
