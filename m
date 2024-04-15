From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7: dvd reading support
Date: Mon, 15 Apr 2024 09:31:37 +0000
Message-ID: <304183.rc1565472462@nixpkgs.nixlore.dev>
In-Reply-To: <304183.patch.68cb245ca1ad@nixpkgs.nixlore.dev>
References: <304183@nixpkgs.nixlore.dev> <304183.patch.68cb245ca1ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304183#discussion_r1565472462
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -48,6 +48,8 @@
>  , withDav1d ? withHeadlessDeps # AV1 decoder (focused on speed and correctness)
>  , withDc1394 ? withFullDeps && !stdenv.isDarwin # IIDC-1394 grabbing (ieee 1394)
>  , withDrm ? withHeadlessDeps && (with stdenv; isLinux || isFreeBSD) # libdrm support
> +, withDvdnav ? withFullDeps && withGPL && lib.versionAtLeast version "7" # needed for DVD demuxing
> +, withDvdread ? withFullDeps && withGPL && lib.versionAtLeast version "7" # needed for DVD demuxing

These aren't used anywhere. Shouldn't the new `enableFeature` calls check for them?
