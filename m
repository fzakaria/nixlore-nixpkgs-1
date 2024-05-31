From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add preRunExtraOptions
Date: Fri, 31 May 2024 16:05:57 +0000
Message-ID: <315356.rc1622639245@nixpkgs.nixlore.dev>
In-Reply-To: <315356.patch.540f4d6633d9@nixpkgs.nixlore.dev>
References: <315356@nixpkgs.nixlore.dev> <315356.patch.540f4d6633d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315356#discussion_r1622639245
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -221,6 +221,12 @@ let
>            example = "hello-world";
>          };
>  
> +        preRunExtraOptions = mkOption {
> +          type = with types; listOf str;
> +          default = [];
> +          description = "Extra options for {command}`${defaultBackend}`.";

Could you provide an example of what someone might use this for?  And perhaps clarify the description a bit, maybe something like...

```suggestion
          description = "Extra options for {command}`${defaultBackend}` that go before the `run` argument.";
          example = ["--log-level=info"];
```
