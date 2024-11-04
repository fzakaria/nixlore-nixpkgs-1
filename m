From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: allow not setting bindaddress
Date: Mon, 04 Nov 2024 22:30:41 +0000
Message-ID: <353681.rc1828478050@nixpkgs.nixlore.dev>
In-Reply-To: <353681.rc1828237589@nixpkgs.nixlore.dev>
References: <353681@nixpkgs.nixlore.dev> <353681.rc1828237589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353681#discussion_r1828478050
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -225,7 +228,8 @@ in
>            bindaddress = mkOption {
>              description = "Address/port combination the webserver binds to.";
>              example = "[::1]:8443";
> -            type = types.str;
> +            default = null;

Sounds good. I've choosen to copy the upstream config to make it more easily accessible in nix for now, but that still won't break existing setups.
