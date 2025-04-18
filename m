From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed: add option to open firewall ports and libraries for hardware encoding support
Date: Fri, 18 Apr 2025 19:56:09 +0000
Message-ID: <399766.rc2051057937@nixpkgs.nixlore.dev>
In-Reply-To: <399766.patch.2db0455735ed@nixpkgs.nixlore.dev>
References: <399766@nixpkgs.nixlore.dev> <399766.patch.2db0455735ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399766#discussion_r2051057937
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
> @@ -25,6 +25,8 @@ appimageTools.wrapAppImage {
>  
>    extraPkgs =
>      pkgs: with pkgs; [
> +      libva
> +      intel-media-driver

Might as well add all the other common VAAPI backends.

```suggestion
      # VAAPI backends
      intel-media-driver
      intel-vaapi-driver
      nvidia-vaapi-driver
      mesa
      # Other dependencies
```

See https://wiki.archlinux.org/title/Hardware_video_acceleration for a description of the various backends. I'm not quite confident that `mesa` will work to add AMD vaapi support, but we'll see.
