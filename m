From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkosi: rename python3 -> python
Date: Fri, 04 Apr 2025 13:20:58 +0000
Message-ID: <396025.rc2028805119@nixpkgs.nixlore.dev>
In-Reply-To: <396025.patch.0f8342b5f490@nixpkgs.nixlore.dev>
References: <396025@nixpkgs.nixlore.dev> <396025.patch.0f8342b5f490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396025#discussion_r2028805119
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -46,7 +46,7 @@ let
>      withKernelInstall = true;
>    };
>  
> -  python3pefile = python.withPackages (_: [ pefile ]);
> +  pythonWithPefile = python.withPackages (_: [ pefile ]);

```suggestion
  pythonWithPefile = python.withPackages (ps: [ ps.pefile ]);
```
Remove pefile from parameters if not used elsewhere.
