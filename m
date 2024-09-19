From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/spotifyd: add package and credentialsFile options to module
Date: Thu, 19 Sep 2024 00:57:09 +0000
Message-ID: <342913.rc1765953633@nixpkgs.nixlore.dev>
In-Reply-To: <342913.patch.65429fea870f@nixpkgs.nixlore.dev>
References: <342913@nixpkgs.nixlore.dev> <342913.patch.65429fea870f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342913#discussion_r1765953633
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -43,24 +69,31 @@ in
> [...]
>      assertions = [
>        {
> -        assertion = cfg.config == "" || cfg.settings == {};
> +        assertion = cfg.config == "" || cfg.settings == { };
>          message = "At most one of the .config attribute and the .settings attribute may be set";
>        }
> +      {
> +        assertion = hasAttr "spotifyd" spotifydConf || hasAttr "global" spotifydConf;

This fails if `config` is used.
