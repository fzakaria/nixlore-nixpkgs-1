From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fromager: init at 0.46.1; elfdeps: init at 0.2.0
Date: Fri, 09 May 2025 16:45:56 +0000
Message-ID: <405570.rc2082094937@nixpkgs.nixlore.dev>
In-Reply-To: <405570.rc2081805341@nixpkgs.nixlore.dev>
References: <405570@nixpkgs.nixlore.dev> <405570.rc2081805341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405570#discussion_r2082094937
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfdeps/package.nix b/pkgs/by-name/el/elfdeps/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "elfdeps";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-2ZACYS2eCFSOFN2mOWxxRgcc9BUNZ065j0ztDqBSlos=";
> +  };

Please explain why it's preferred. It's pypi here because that's what nix-init put here. Nothing in python packaging documentation seems to suggest to use github.

UPD: looks like `nix-init` can also parse github repos. Still, not sure this should be enforced; and if so, should probably be documented. #405714
