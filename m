From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: fixed plugin installation and added vendor hash assertion
Date: Thu, 11 Jul 2024 07:29:49 +0000
Message-ID: <279967.rc1673542423@nixpkgs.nixlore.dev>
In-Reply-To: <279967.patch.7bcb9ccbe890@nixpkgs.nixlore.dev>
References: <279967@nixpkgs.nixlore.dev> <279967.patch.7bcb9ccbe890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279967#discussion_r1673542423
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
> @@ -1,12 +1,17 @@
> [...]
>  , fetchFromGitHub
>  , installShellFiles
>  , externalPlugins ? []
> -, vendorHash ? "sha256-tp22jj6DNnYFQhtAFW2uLo10ty//dyNqIDH2egDgbOw="
> +, vendorHash ? defaultVendorHash
>  }:
>  
> +assert lib.assertMsg (builtins.length externalPlugins > 0 -> vendorHash != defaultVendorHash) "Vendor hash must be changed when using external plugins";

```suggestion
assert lib.assertMsg (builtins.length externalPlugins > 0 -> vendorHash != defaultVendorHash) "Vendor hash must be overriden when using external plugins";
```
