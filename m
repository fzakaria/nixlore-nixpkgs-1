From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: add some key reverse-dependencies to passthru.tests
Date: Sun, 10 Mar 2024 18:20:31 +0000
Message-ID: <294766.rc1518924432@nixpkgs.nixlore.dev>
In-Reply-To: <294766.patch.011566614fe4@nixpkgs.nixlore.dev>
References: <294766@nixpkgs.nixlore.dev> <294766.patch.011566614fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294766#discussion_r1518924432
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qpdf/default.nix b/pkgs/development/libraries/qpdf/default.nix
> @@ -24,6 +37,15 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  passthru.tests = {
> +    pikepdf = python3.pkgs.pikepdf;

```suggestion
    inherit (python3.pkgs) pikepdf;
```
