From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrouter: init
Date: Tue, 06 Oct 2026 12:32:30 +0000
Message-ID: <390619.rc4195261118@nixpkgs.nixlore.dev>
In-Reply-To: <390619.rc4115741965@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev> <390619.rc4115741965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619#discussion_r4195261118
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tlsrouter.nix b/nixos/modules/services/networking/tlsrouter.nix
> @@ -0,0 +1,105 @@
> [...]
> +            type = types.nonEmptyStr;
> +            description = "Backend address";
> +            example = "localhost:1234";
> +          };
> +        }
> +      );
> +      description = "TLSRouter requires a configuration that tells it what backend to use for a given hostname";
> +      example = {

You could use `lib.literalExpression` if you want to keep the same comments in the example.
Or just drop the comments and include them in the desc like : 
```nix
description = ''
  Maps TLS server names to backend addresses.

  Route names may be exact hostnames, DNS-style wildcard patterns, or
  slash-delimited RE2 regular expressions. Set `proxy = true` when the
  selected backend accepts the HAProxy PROXY protocol.
'';
``
