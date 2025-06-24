From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: create lpadmin group and add it SystemGroups
Date: Tue, 24 Jun 2025 12:14:08 +0000
Message-ID: <419233.rc2163814218@nixpkgs.nixlore.dev>
In-Reply-To: <419233.patch.bd09794abe40@nixpkgs.nixlore.dev>
References: <419233@nixpkgs.nixlore.dev> <419233.patch.bd09794abe40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419233#discussion_r2163814218
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -71,7 +71,7 @@ let
>      };
>  
>    cupsFilesFile = writeConf "cups-files.conf" ''
> -    SystemGroup root wheel
> +    SystemGroup root wheel ${lib.optionalString (cfg.extraSystemGroup != null) cfg.extraSystemGroup}

`man cups-files.conf` says the default is `"admin", "lpadmin", "root", "sys", and/or "system"`. Why don't we at least add "lpadmin" unconditionally, update the documentation, and not add the extraSystemGroup option?
