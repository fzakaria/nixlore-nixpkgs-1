From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:33:14 +0000
Message-ID: <353651.rc1871711791@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871612677@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871612677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871711791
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

An empty string is not interpreted the same. Conduit users have tried this when they used the Conduit module on top of conduwuit in an attempt to make UNIX sockets work, and it does not work. The underlying type in Rust for these options is an `IpAddr`, an empty string does not parse to that and will fail config deserialisation. It's unnecessary complexity and potential mass config breakage if I change these to strings and start converting them. 

It's the same situation with the `port` config option, the underlying type is a `u16`. An empty string does not parse to that and will fail config deserialisation.

I can't comment on the converting null part, but there is a clear difference between unsetting a config option by not specifying it, and setting it to an empty string. And I can say that for UNIX sockets to work, it needs to be unset completely, not set to an empty string or a null value.

I have posted an example already at the start of the PR of how this config module should translate to TOML for UNIX sockets to work.
