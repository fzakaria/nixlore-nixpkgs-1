From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide `key` attribute for anonymous modules created with mkRemovedOptionModule and mkRenamedOptionModule
Date: Sun, 04 May 2025 11:44:31 +0000
Message-ID: <398456.rc2072594765@nixpkgs.nixlore.dev>
In-Reply-To: <398456.patch.76ed50ea6a06@nixpkgs.nixlore.dev>
References: <398456@nixpkgs.nixlore.dev> <398456.patch.76ed50ea6a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398456#discussion_r2072594765
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1829,6 +1830,7 @@ let
>          opt.type or (types.submodule { });
>      in
>      {
> +      key = "renamedOptionModule#" + concatStringsSep "_" from + "->" + concatStringsSep "_" to;

```suggestion
      key = "renamedOptionModule:" + builtins.toJSON { inherit from to; };
```
