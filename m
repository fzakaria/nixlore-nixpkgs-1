From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: include pre-defined spam-filter
Date: Sun, 23 Jun 2024 07:23:28 +0000
Message-ID: <321828.rc1649976177@nixpkgs.nixlore.dev>
In-Reply-To: <321828.rc1649825870@nixpkgs.nixlore.dev>
References: <321828@nixpkgs.nixlore.dev> <321828.rc1649825870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321828#discussion_r1649976177
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -62,6 +64,9 @@ in {
>        resolver.public-suffix = lib.mkDefault [
>          "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
>        ];
> +      config.resource = {
> +        spam-filter = lib.mkIf cfg.spam-filter "file://${cfg.package}/etc/stalwart/spamfilter.toml";
> +      };

That was actually the first logic I had also, but I wasn't sure how to use the imperative then.

I wasn't able test yet what happens when I see the value to "false"., doesn't it treat as URL later and will print and error?

If not could you point me to the code that is treating the "false"?
I'll try to test that later on my machine.

Anyways we could still disable it with overriding to `null` which is possibly also just okay for me.


Edit: or is that exiting in case `Some(false)`? I am not a rust developer, I thought it will return true in case there is any value. 
https://github.com/stalwartlabs/mail-server/blob/a1aa12f165e5a29e541e3cad798722d20993ac52/crates/common/src/manager/mod.rs#L44
