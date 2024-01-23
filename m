From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_why3:_1.7.0_=E2=86=92_1.7.1_&_related_fixes_&_i?= =?utf-8?q?mprovements?=
Date: Tue, 23 Jan 2024 06:18:48 +0000
Message-ID: <283101.rc1462773560@nixpkgs.nixlore.dev>
In-Reply-To: <283101.patch.fc9bf3f31e15@nixpkgs.nixlore.dev>
References: <283101@nixpkgs.nixlore.dev> <283101.patch.fc9bf3f31e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283101#discussion_r1462773560
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
> @@ -44,10 +47,19 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  configureFlags = [ "--enable-verbose-make" ];
> +  configureFlags = [ "--enable-verbose-make"
> +    (if ideSupport then "--enable-ide" else "--disable-ide")

```suggestion
    (lib.enableFeature ideSupport "ide")
```
