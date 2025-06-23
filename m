From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:58:37 +0000
Message-ID: <416840.rc2160671486@nixpkgs.nixlore.dev>
In-Reply-To: <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160671486
X-GitHub-Login: dotlambda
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

```suggestion
                oneOf [
                  null
                  str
                  (listOf str)
```
would work if `types.null` were a thing. Should it?
