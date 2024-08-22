From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Thu, 22 Aug 2024 13:43:06 +0000
Message-ID: <336002.rc1727087915@nixpkgs.nixlore.dev>
In-Reply-To: <336002.patch.fb54db155dee@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.patch.fb54db155dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1727087915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reprint/default.nix b/pkgs/development/python-modules/reprint/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Yinzo";
> +    repo = "reprint";
> +    rev = "${version}";
> +    hash = "sha256-99FC12LcvvRRwNAxDSvWo9vRYmieL0JHSaCJqO/UGEs=";
> +  };
> +  doCheck = false; # Disable tests due to unnecessary dependency on backports.shutil_get_terminal_size

Why not drop the dep then? we want to run tests.

Also doCheck should be between dependencies and pythonImportsCheck
