From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x2goserver: Support sudo-rs
Date: Mon, 27 Nov 2023 18:24:02 +0000
Message-ID: <265730.rc1406576212@nixpkgs.nixlore.dev>
In-Reply-To: <265730.rc1405473444@nixpkgs.nixlore.dev>
References: <265730@nixpkgs.nixlore.dev> <265730.rc1405473444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265730#discussion_r1406576212
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/x2goserver.nix b/nixos/modules/services/networking/x2goserver.nix
> @@ -160,5 +160,8 @@ in {
>      security.sudo.extraConfig = ''
>        Defaults  env_keep+=QT_GRAPHICSSYSTEM
>      '';
> +    security.sudo-rs.extraConfig = ''
> +      Defaults  env_keep+=QT_GRAPHICSSYSTEM

AFAIK, all versions of `sudo-rs` that ever went into `nixpkgs` (so 0.1.0 onwards) had support, yes.

(If you were thinking of the issue I opened, that was for things like `Defaults:user_blah env_keep+=FOO` which are scoped to a specific user or group.)
