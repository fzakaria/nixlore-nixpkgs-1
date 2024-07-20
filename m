From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sat, 20 Jul 2024 09:48:01 +0000
Message-ID: <328582.rc1685352082@nixpkgs.nixlore.dev>
In-Reply-To: <328582.patch.3cf427ebe33c@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.patch.3cf427ebe33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685352082
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
> @@ -1,276 +1,527 @@
> [...]
> +        "bin/unxz"
> +      ];
>      };
> -    cacert = fetchURL rec {
> -      url = "https://curl.haxx.se/ca/cacert-2020-01-01.pem";
> -      sha256 = "07q808n307gzaga93abpf6an7c3rd35p18psdc1dd83lspgp1xxd";
> -      executable = false;
> +    cacert = linkBS {

```suggestion
    cacert = linkBootstrap {
```
