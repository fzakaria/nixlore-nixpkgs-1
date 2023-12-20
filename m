From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 20 Dec 2023 01:42:20 +0000
Message-ID: <272865.rc1432095311@nixpkgs.nixlore.dev>
In-Reply-To: <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1432095311
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +128,95 @@ let
> [...]
> +  {
> +    options = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = mdDoc ''
> +          Specifies if TLS should be enabled if this is false TLS will be
> +          completely disabled, even if tls.require is true.

```suggestion
          Specifies if TLS should be enabled. If this is set to `false`, TLS will be
          completely disabled, even if `tls.require` is set to `true`.
```

not sure about the "set to", sounds more correct to me
