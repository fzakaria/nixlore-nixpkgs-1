From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Sun, 29 Dec 2024 11:22:07 +0000
Message-ID: <368631.rc1899111943@nixpkgs.nixlore.dev>
In-Reply-To: <368631.rc1899110681@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.rc1899110681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899111943
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -79,8 +78,13 @@ let
>      inherit pname version meta;
>  
>      src = fetchArtifact {
> -      filename = "Spotube-linux-x86_64.deb";
> -      hash = "sha256-x75ie9FXunClMT+YZVFlvl2VSDl933QYMRpEYjJ8YhY=";
> +      filename =

I agree, that's a bit more readable.

Another alternative would be something like this:
```nix
src = let
  sources = {
    "aarch64-linux" = fetchArtifact {
      filename = "Spotube-linux-aarch64.deb";
      hash = "sha256-KBuUAgUU6c/rBkkbpYjSarzckIoi+gRtCkumvtaoras=";
    };
    "x86_64-linux" = fetchArtifact {
      filename = "Spotube-linux-x86_64.deb";
      hash = "sha256-vzzK3csyKYP6fKKIoysziBsc2tqrg5LXS/6KoXBtNVI=";
    };
  };
in sources.${stdenv.hostPlatform.system};
```
