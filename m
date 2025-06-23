From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 04:13:52 +0000
Message-ID: <416840.rc2160681885@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2160671486@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2160671486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160681885
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -584,6 +514,163 @@ in
> [...]
> +            };
> +
> +            mydestination = mkOption {
> +              type =
> +                with types;
> +                nullOr (oneOf [
> +                  str
> +                  (listOf str)

If it were a thing we could convert option types.

```patch
- type = with types; nullOr str;
+ type = with types; oneOf [ null str ];
```

and I'm not sure if that is a meaningful improvement.
