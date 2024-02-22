From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nosql-workbench: init at 3.11.0
Date: Thu, 22 Feb 2024 19:28:02 +0000
Message-ID: <290491.rc1499809787@nixpkgs.nixlore.dev>
In-Reply-To: <290491.patch.ea6c85e31970@nixpkgs.nixlore.dev>
References: <290491@nixpkgs.nixlore.dev> <290491.patch.ea6c85e31970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290491#discussion_r1499809787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nosql-workbench/package.nix b/pkgs/by-name/no/nosql-workbench/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +      url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-mac-arm64-${version}.dmg";
> +      hash = "sha256-LzHiCMrDOWDuMNkkojLgKn+UG7x76wSAz0BapyWkAzU=";
> +    };
> +    x86_64-linux = {
> +      url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-linux-${version}.AppImage";
> +      hash = "sha256-cDOSbhAEFBHvAluxTxqVpva1GJSlFhiozzRfuM4MK5c=";
> +    };
> +  }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");

```suggestion
  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
```
