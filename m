From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:15:41 +0000
Message-ID: <341095.rc1862723308@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.294ee03f314b@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.294ee03f314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862723308
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +        hash = "sha256-y1LMwsnMXTVI8RsH07gSNQyKJfubDR+KYAkC8aHIYKw=";
> +      })
> +    */
> +    # TypeError: int() argument must be a string, a bytes-like object or a real number, not 'dict'
> +    ./whydoesthisneedfixing.patch
> +  ];
> +
> +  build-system = [ setuptools ];

```suggestion
  nativeBuildInputs = [
    setuptoolsBuildHook
    pypaInstallHook
  ];
```
