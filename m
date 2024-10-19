From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sat, 19 Oct 2024 15:51:20 +0000
Message-ID: <305538.rc1807391446@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1698037682@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1698037682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1807391446
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,370 @@
> [...]
> +        Databases in this directory are recreated upon startup, so ideally they should live in ephemeral storage for best performance.
> +      '';
> +    };
> +    cyrusSettings = mkOption {
> +      type = submodule {
> +        options = {
> +          START = mkOption {
> +            default = {

I don't think so. 

cyrus-imap provides a highly customized framework. Everything that needs to be run is defined in `cyrus.conf`.
