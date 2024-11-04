From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: allow not setting bindaddress
Date: Mon, 04 Nov 2024 19:00:29 +0000
Message-ID: <353681.rc1828237589@nixpkgs.nixlore.dev>
In-Reply-To: <353681.patch.abeafd2a72c3@nixpkgs.nixlore.dev>
References: <353681@nixpkgs.nixlore.dev> <353681.patch.abeafd2a72c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353681#discussion_r1828237589
X-GitHub-Login: oddlama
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

I think it would be nicer to just repeat the upstream default in our default in nix. Then there won't be any confusion as to what the default actually will turn out to be and it allows users to refer to `config.kanidm.serverSettings.bindaddress` in other configuration files (e.g. nginx).
