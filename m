From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:04:38 +0000
Message-ID: <353651.rc1871654315@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871612677@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871612677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871654315
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +            default = "";
> +            example = "example.com";
> +            description = "The server_name is the name of this server. It is used as a suffix for user # and room ids.";
> +          };
> +          global.address = lib.mkOption {
> +            type = lib.types.nullOr (
> +              lib.types.oneOf [
> +                lib.types.nonEmptyStr

@niklaskorz is correct; these are perfectly valid usages of the `address` and `port` config options:

```
# listen only on IPv4 localhost
address = "127.0.0.1"

# listen only on IPv4 and IPv6 localhost (the default)
address = ["127.0.0.1", "::1"]

# this is also perfectly valid to listen on only IPv4 localhost
address = ["127.0.0.1"]

(the same applies for port)
```

When setting a UNIX socket, this **must** be unset. If `null` in Nix translates to that, then it must be that.

So from my understanding, this should be left as is.
