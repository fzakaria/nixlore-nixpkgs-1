From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.emojis: init at 0.7.0
Date: Wed, 02 Apr 2025 09:42:51 +0000
Message-ID: <390828.rc2024477757@nixpkgs.nixlore.dev>
In-Reply-To: <390828@nixpkgs.nixlore.dev>
References: <390828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390828#discussion_r2024477757
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +buildPythonPackage {
> +  pname = "emojis";
> +  inherit version;
> +  pyproject = true;
> +
> +  build-system = [ setuptools ];
> +
> +  disabled = pythonOlder "3.4";

nit: this is not really needed, we don't ship such old python releases. And while it can be helpful for out-of-tree-users, python 3.4 has been EOL for 6 years now
