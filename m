From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Sun, 29 Dec 2024 11:11:49 +0000
Message-ID: <368631.rc1899110681@nixpkgs.nixlore.dev>
In-Reply-To: <368631.patch.58d41c40081a@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.patch.58d41c40081a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899110681
X-GitHub-Login: drupol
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

What you could also do is the following:

```nix
src = let
  sources = {
    "aarch64-linux" = {
      filename = "Spotube-linux-aarch64.deb";
      hash = "sha256-KBuUAgUU6c/rBkkbpYjSarzckIoi+gRtCkumvtaoras=";
    };
    "x86_64-linux" = {
      filename = "Spotube-linux-x86_64.deb";
      hash = "sha256-vzzK3csyKYP6fKKIoysziBsc2tqrg5LXS/6KoXBtNVI=";
    };
  };

  source = sources.${stdenv.hostPlatform.system};

in fetchArtifact {
  inherit (source) filename hash;
};
```
