From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucap: fix overriding with overrideAttrs
Date: Tue, 17 Jun 2025 14:53:15 +0000
Message-ID: <417562.rc2152487195@nixpkgs.nixlore.dev>
In-Reply-To: <417562.patch.b1a2ad327bbd@nixpkgs.nixlore.dev>
References: <417562@nixpkgs.nixlore.dev> <417562.patch.b1a2ad327bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417562#discussion_r2152487195
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucap/package.nix b/pkgs/by-name/gn/gnucap/package.nix
> @@ -53,42 +35,59 @@ stdenv.mkDerivation {
> [...]
> +        gnucap = finalAttrs.finalPackage;
> +        selectedPlugins = p gnucap.plugins;
> +        wrapper = writeScript "gnucap" ''
> +          export GNUCAP_PLUGPATH=${gnucap}/lib/gnucap
> +          for plugin in ${builtins.concatStringsSep " " selectedPlugins}; do
> +            export GNUCAP_PLUGPATH=$plugin/lib/gnucap:$GNUCAP_PLUGPATH
> +          done
> +          ${lib.getExe gnucap}

Unrelated to your PR: should be `exec` here
