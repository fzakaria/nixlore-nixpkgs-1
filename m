From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/automx2: multi-domain support, service improvements, configurability
Date: Fri, 03 Jan 2025 22:12:40 +0000
Message-ID: <370074.rc1902204931@nixpkgs.nixlore.dev>
In-Reply-To: <370074.rc1901414030@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev> <370074.rc1901414030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074#discussion_r1902204931
X-GitHub-Login: eliasp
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

Do you refer to the individual checks or the overall approach?
- individual checks: I'll add comments to make them easier to understand
- general approach: my goal was, to properly validate the JSON datastructure that needs to be passed to `/initdb` to catch issues at evaluation instead of at runtime with a failing service startup…
  - Is there a better way than using custom types?
  - Is my approach of using type checks wrong?
