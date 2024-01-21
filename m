From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/slskd: refactor and add config file options
Date: Sun, 21 Jan 2024 19:52:05 +0000
Message-ID: <281075.rc1461087877@nixpkgs.nixlore.dev>
In-Reply-To: <281075.rc1460885567@nixpkgs.nixlore.dev>
References: <281075@nixpkgs.nixlore.dev> <281075.rc1460885567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281075#discussion_r1461087877
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -2,120 +2,242 @@
> [...]
>        default = false;
>      };
>  
>      settings = mkOption {
> -      description = lib.mdDoc ''
> -        Configuration for slskd, see
> -        [available options](https://github.com/slskd/slskd/blob/master/docs/config.md)
> -        `APP_DIR` is set to /var/lib/slskd, where default download & incomplete directories,

From what I can tell, https://github.com/slskd/slskd/blob/master/docs/config.md only refers to it when specifying the default download directories. The defaults for these are explicitly defined at the specific options, which I think might be a better solution than mentioning `APP_DIR` just for these two directories.
Logs and internal data are also stored in the application directory, but since logging is disabled anyways and the data isn't user-facing, I don't think they need to be mentioned either.
Is there another reference to `APP_DIR` I'm missing?
