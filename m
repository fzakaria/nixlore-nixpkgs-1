From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-directory-connector: init GUI at 2023.10.0
Date: Tue, 06 Feb 2024 17:12:13 +0000
Message-ID: <284623.rc1480277281@nixpkgs.nixlore.dev>
In-Reply-To: <284623.rc1478059437@nixpkgs.nixlore.dev>
References: <284623@nixpkgs.nixlore.dev> <284623.rc1478059437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284623#discussion_r1480277281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +      mkdir -p $out/libexec/bitwarden-directory-connector
> +      cp -R build-cli node_modules $out/libexec/bitwarden-directory-connector
> +
> +      # needs to be wrapped with nodejs so that it can be executed
> +      chmod +x $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js
> +      mkdir -p $out/bin
> +      ln -s $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js $out/bin/bitwarden-directory-connector-cli

No, it just makes constructing overrides easier because you can omit the previous postInstall
