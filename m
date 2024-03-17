From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbfc-linux: init at 0.1.15
Date: Sun, 17 Mar 2024 14:26:52 +0000
Message-ID: <296199.rc1527524419@nixpkgs.nixlore.dev>
In-Reply-To: <296199.patch.ba10aacec83e@nixpkgs.nixlore.dev>
References: <296199@nixpkgs.nixlore.dev> <296199.patch.ba10aacec83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296199#discussion_r1527524419
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "nbfc-linux";
> +  version = "0.1.15";
> +
> +  src = fetchgit {
> +    url = "https://github.com/nbfc-linux/nbfc-linux.git";
> +    rev = "c2406d2e64341e91d0a040ee2157e67dd02ccc79";
> +    hash = "sha256-3+2qfW4Oo5/cLt5Ya7pHnh1t6hURYtaIEqM1CPS5R8E=";
> +  };

Please use `fetchFromGitHub` with `version = "v${finalAttrs.version}"`. This is more efficient than using `fetchgit` because it downloads just the version tarball instead of the whole repo.
