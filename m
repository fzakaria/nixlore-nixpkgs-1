From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdbq: init at 2.6.7
Date: Fri, 20 Dec 2024 17:03:29 +0000
Message-ID: <352135.rc1894178587@nixpkgs.nixlore.dev>
In-Reply-To: <352135.patch.9a1da01275a9@nixpkgs.nixlore.dev>
References: <352135@nixpkgs.nixlore.dev> <352135.patch.9a1da01275a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352135#discussion_r1894178587
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsdbq/package.nix b/pkgs/by-name/dn/dnsdbq/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    tests = {
> +      version = testers.testVersion {
> +        package = dnsdbq;
> +        command = "dnsdbq -v";
> +      };
> +    };
> +  };
> +

```suggestion

  nativeBuildInputs = [
    curl # curl-config
  ];

```
This will be required once #178468 is implemented, so better have it fixed now.
