From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: fix build by pinning openimageio to 2.4.15.0
Date: Mon, 04 Dec 2023 01:48:15 +0000
Message-ID: <271909.rc1413288628@nixpkgs.nixlore.dev>
In-Reply-To: <271909.patch.931de380e145@nixpkgs.nixlore.dev>
References: <271909@nixpkgs.nixlore.dev> <271909.patch.931de380e145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271909#discussion_r1413288628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -19,6 +19,16 @@
>  , qttools
>  }:
>  
> +let
> +  openimageio' = openimageio.overrideAttrs (old: rec {

```suggestion
  # https://github.com/olive-editor/olive/issues/2284
  openimageio' = openimageio.overrideAttrs (old: rec {
```
