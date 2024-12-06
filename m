From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: fix strictDeps
Date: Fri, 06 Dec 2024 16:19:23 +0000
Message-ID: <362116.rc1873649847@nixpkgs.nixlore.dev>
In-Reply-To: <362116.patch.9e8fac2a586b@nixpkgs.nixlore.dev>
References: <362116@nixpkgs.nixlore.dev> <362116.patch.9e8fac2a586b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362116#discussion_r1873649847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
> @@ -11,7 +11,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "man" "doc" ];
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  strictDeps = true;
> +  nativeBuildInputs = [ makeWrapper perl ];
>    buildInputs = [ perl procps ];

```suggestion
  buildInputs = [ procps ];
```
actually do we need this now at all?
