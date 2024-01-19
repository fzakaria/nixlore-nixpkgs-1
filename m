From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyd: add test & use systemd LoadCredential
Date: Fri, 19 Jan 2024 01:49:29 +0000
Message-ID: <281904.rc1458185125@nixpkgs.nixlore.dev>
In-Reply-To: <281904.patch.c34493d7c0a1@nixpkgs.nixlore.dev>
References: <281904@nixpkgs.nixlore.dev> <281904.patch.c34493d7c0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281904#discussion_r1458185125
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -64,8 +64,7 @@ in
>          apply = value: if value == null then null else toString value;
>          description = lib.mdDoc ''
>            File containing the password to use for basic authentication.
> -          For insecurely putting the password in the globally readable store use
> -          `pkgs.writeText "ttydpw" "MyPassword"`.
> +          For setting the password use `pkgs.writeText "ttydpw" "MyPassword"`.

This is still insecure right? Hiding the store path is by no means a security mechanism.
