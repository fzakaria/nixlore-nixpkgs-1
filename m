From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sun, 29 Oct 2023 20:23:06 +0000
Message-ID: <263242.rc1375506284@nixpkgs.nixlore.dev>
In-Reply-To: <263242.patch.14ff056b465b@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.patch.14ff056b465b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375506284
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs =
> +    [
> +      gobject-introspection
> +      wrapGAppsHook4
> +    ]
> +    ++ (with python3Packages; [ ordered-set nuitka ]);

```suggestion
    ++ (with python3Packages; [ nuitka ]);
```
@natsukium had me add `ordered-set` to nuitka's propagatedBuildInputs so it is not needed here.
