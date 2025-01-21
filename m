From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/automx2: multi-domain support, service improvements, configurability
Date: Tue, 21 Jan 2025 14:36:09 +0000
Message-ID: <370074.rc1923843936@nixpkgs.nixlore.dev>
In-Reply-To: <370074.rc1901414030@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev> <370074.rc1901414030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074#discussion_r1923843936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
> @@ -8,6 +8,64 @@
> [...]
> +      else if x.type != "imap" && x.type != "smtp" then
> +        false
> +      else if !lib.types.str.check x.name then
> +        false
> +      else if !lib.types.port.check x.port then
> +        false
> +      else
> +        true;

The general approach I must admit. It would be cool, if we could just validate the config with the upstream program. That would make maintenance a lot easier.
