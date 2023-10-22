From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Sun, 22 Oct 2023 16:43:19 +0000
Message-ID: <262401.rc1367935038@nixpkgs.nixlore.dev>
In-Reply-To: <262401.r1691460942@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev> <262401.r1691460942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#discussion_r1367935038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -104,4 +104,9 @@ in
>        "tls13"
>      ];
>    };
> +
> +  wolfssl-haproxy = buildWolfSSL {
> +    variant = "haproxy";
> +    extraOptions = [ "quic" ];
> +  };

```suggestion
  wolfssl-haproxy = wolfssl.overrideAttrs (oldAttrs: {
    pname = "wolfssl-haproxy";

    configureFlags = oldAttrs.configureFlags ++ [
      "--enable-haproxy"
      "--enable-quic"
    ];
  });
```
with this simple change we can almost completely discard the previous commit.
