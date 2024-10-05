From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buckets: init at 0.75.0
Date: Sat, 05 Oct 2024 22:19:26 +0000
Message-ID: <346573.rc1788722051@nixpkgs.nixlore.dev>
In-Reply-To: <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
References: <346573@nixpkgs.nixlore.dev> <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346573#discussion_r1788722051
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    inherit hash;
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  name = pname;
> +  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libsodium ];

```suggestion
  name = pname;
  
  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libsodium ];
```
