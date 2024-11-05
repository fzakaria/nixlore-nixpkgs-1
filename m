From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/openvpn: configs supports customArguments
Date: Tue, 05 Nov 2024 15:30:23 +0000
Message-ID: <329265.rc1829561997@nixpkgs.nixlore.dev>
In-Reply-To: <329265.patch.e81d72526814@nixpkgs.nixlore.dev>
References: <329265@nixpkgs.nixlore.dev> <329265.patch.e81d72526814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329265#discussion_r1829561997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -149,6 +165,13 @@ in
>              '';
>            };
>  
> +          additionalArgs = mkOption {
> +            default = "";
> +            example = ["--pkcs11-id" "$PKCS11ID"];
> +            type = types.listOf types.str;
> +            description = "Additional arguments passed to systemd service, can be used for custom PKCS options.";

```suggestion
            description = ''
              Additional arguments passed to openvpn.
              Can be used for e.g. custom PKCS options.
            '';
```
