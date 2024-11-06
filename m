From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Wed, 06 Nov 2024 22:09:59 +0000
Message-ID: <353707.rc1831770994@nixpkgs.nixlore.dev>
In-Reply-To: <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1831770994
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -472,12 +485,16 @@ in
>        '';
>      }) cfg.ensureUsers;
>  
> +    warnings = lib.optional (cfg.enableTCPIP == true) ''
> +      Behaviour of `services.postgresql.enableTCPIP` changed from binding on all interfaces to binding on localhost in addition to the unix socket.

This is wrong: there's now an option called `listenAddresses` that controls where to listen.

Generally, I'm wondering if we shouldn't just deprecate the `enableTCPIP` option and give users fine-grained control over the listen address part.

In fact, we don't even need a `listenAddresses` option, we can just define the option in the freeform settings type (I mean `settings.listen_addresses`).

I.e.

* `options.services.postgresql.enableTCPIP` gives a deprecation warning.
* if `enableTCPIP` is set, keep the old behavior (and remove it after a while - given that this is a rather central piece, we may want to go that route).
* when it's `null`, don't touch `listen_addresses`.

Does that make sense?
