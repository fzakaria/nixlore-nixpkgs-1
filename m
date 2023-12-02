From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sat, 02 Dec 2023 22:51:18 +0000
Message-ID: <271772.rc1412891674@nixpkgs.nixlore.dev>
In-Reply-To: <271772.patch.c1f435acb5b9@nixpkgs.nixlore.dev>
References: <271772@nixpkgs.nixlore.dev> <271772.patch.c1f435acb5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772#discussion_r1412891674
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -12,21 +12,31 @@ in
> [...]
> +          ".tar.gz"
> +        ];
> +    in fetchurl {
> +      urls = map mkUrl (lib.attrsets.cartesianProductOfSets {
> +        urlStem = [ "" "https://web.archive.org/web/" ];
> +        archSuffix = [ "_x86_64" "" ];
> +      });
> +      sha256 = "0nkyidxyp8r7jgdjld6f1bsk59927rw0n1n4j492ncwblwszmp0j";

```suggestion
      hash = "0nkyidxyp8r7jgdjld6f1bsk59927rw0n1n4j492ncwblwszmp0j";
```

you will also need to change has to SRI representation
