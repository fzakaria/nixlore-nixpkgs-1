From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pass: add tail extension
Date: Tue, 02 Jul 2024 06:41:27 +0000
Message-ID: <322735.rc1661920385@nixpkgs.nixlore.dev>
In-Reply-To: <322735.r2152830392@nixpkgs.nixlore.dev>
References: <322735@nixpkgs.nixlore.dev> <322735.r2152830392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322735#discussion_r1661920385
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "pass-tail";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "palortoff";
> +    repo = "pass-extension-tail";
> +    rev = "v${version}";
> +    sha256 = "RyPXW4Lgx6GdF9j+zEJqKRGxinDwPCmF9WXJ5yW4Pcc=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
