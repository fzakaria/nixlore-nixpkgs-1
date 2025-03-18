From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treefmt: add configuration wrappers
Date: Tue, 18 Mar 2025 07:09:49 +0000
Message-ID: <390147.rc2000348967@nixpkgs.nixlore.dev>
In-Reply-To: <390147.patch.447f275222a9@nixpkgs.nixlore.dev>
References: <390147@nixpkgs.nixlore.dev> <390147.patch.447f275222a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147#discussion_r2000348967
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/build-config.nix b/pkgs/by-name/tr/treefmt/build-config.nix
> @@ -0,0 +1,26 @@
> [...]
> +  settingsFormat = formats.toml { };
> +  configuration = lib.evalModules {
> +    modules = [
> +      {
> +        freeformType = settingsFormat.type;
> +      }
> +      {
> +        _file = "<treefmt2.buildConfig args>";

Best to use ./build-config.nix to provide the actual context.
