From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 11:43:36 +0000
Message-ID: <331150.rc1698369807@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698369807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,114 +1,167 @@
> [...]
> +      "--property:DefineConstants=${lib.strings.concatStringsSep "%3B" constants}"
> +    )
> +  ];
> +
>    preConfigure = ''
> -    substituteInPlace Directory.Build.props \
> -      --replace '</PropertyGroup>' '<ErrorOnDuplicatePublishOutputFiles>false</ErrorOnDuplicatePublishOutputFiles></PropertyGroup>'
> +    # TODO: Should we patch the desktop file here?

```suggestion
```
in preConfigure no patching should happen.
