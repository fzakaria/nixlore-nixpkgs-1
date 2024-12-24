From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-firewall-tool: misc improvements
Date: Tue, 24 Dec 2024 21:07:09 +0000
Message-ID: <365207.rc1896963198@nixpkgs.nixlore.dev>
In-Reply-To: <365207.patch.d57da575efba@nixpkgs.nixlore.dev>
References: <365207@nixpkgs.nixlore.dev> <365207.patch.d57da575efba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365207#discussion_r1896963198
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -1,17 +1,49 @@
> [...]
>  
> -  text = builtins.readFile ./nixos-firewall-tool.sh;
> +  src = lib.fileset.toSource {
> +    root = ./.;
> +    fileset = lib.fileset.fileFilter (file: !file.hasExt "nix") ./.;
> +  };
> +
> +  buildInputs = [ bash ];

You might want to enable `strictDeps` if you are adding bash already ^^
