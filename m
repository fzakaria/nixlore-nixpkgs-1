From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Mon, 29 Jul 2024 00:35:11 +0000
Message-ID: <330706.rc1694387008@nixpkgs.nixlore.dev>
In-Reply-To: <330706.rc1694354798@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev> <330706.rc1694354798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1694387008
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,126 @@
> [...]
> +        '';
> +      };
> +
> +      configDir = mkOption {
> +        type = path;
> +        default = "/var/lib/ersatztv";
> +        description = ''
> +          Directory containing the server configuration files and SQLite Database file

The only config file is optional and not currently being created (that will change if I get [this request](https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1694322938) working).

Looked into it a little more, it also puts it's caches and logs there... Splitting it out could get a little messy and deviates from upstream a little more than I'd like to keep track of. We could probably put in a request to the upstream project to have a bit more configuration of where things are. For reference, this is how the two environment variables are used: https://github.com/ErsatzTV/ErsatzTV/blob/main/ErsatzTV.Core/FileSystemLayout.cs#L66
