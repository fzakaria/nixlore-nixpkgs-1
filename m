From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Tue, 11 Jun 2024 15:23:24 +0000
Message-ID: <312866.rc1635084609@nixpkgs.nixlore.dev>
In-Reply-To: <312866.patch.7f233a76275c@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev> <312866.patch.7f233a76275c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#discussion_r1635084609
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-documents/default.nix b/pkgs/development/python-modules/netbox-documents/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  propagatedBuildInputs = [
> +    drf-extra-fields
> +  ];
> +
> +  checkInputs = [
> +    netbox
> +  ];
> +

```suggestion
  # there are no tests
  doCheck = false;
  
  # also, we can't enable pythonImportsCheck probably because of the plugin system
```
Could you disable tests explicitly?

I'm not sure why `pythonImportsCheck` fails, but I guess because of the plugin system.
I have seen the similar problem with the sphinx plugin, which is the documentation tool.
