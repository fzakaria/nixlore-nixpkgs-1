From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Thu, 02 Oct 2025 07:51:06 +0000
Message-ID: <402179.c3359684977@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3359684977
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently use `nixos-unstable` branch on commit `e9f00bd893984bc8ce46c895c3bf7cac95331127` as nixpkgs with this yt-dlp package:
```nix
pkgs.yt-dlp.override { ffmpeg-headless = pkgs.ffmpeg-full; }
```

And this is my `yt-dlp --list-impersonate-targets` output:
```console
[info] Available impersonate targets
Client        OS           Source
------------------------------------
Safari-17.2   Ios-17.2     curl_cffi
Safari-18.0   Ios-18.0     curl_cffi
Safari-18.4   Ios-18.4     curl_cffi
Safari-26.0   Ios-26.0     curl_cffi
Chrome-99     Android-12   curl_cffi
Chrome-131    Android-14   curl_cffi
Tor-14.5      Macos-14     curl_cffi
Edge-99       Windows-10   curl_cffi
Edge-101      Windows-10   curl_cffi
Firefox-133   Macos-14     curl_cffi
Firefox-135   Macos-14     curl_cffi
Safari-15.3   Macos-14     curl_cffi
Safari-15.5   Macos-14     curl_cffi
Safari-17.0   Macos-14     curl_cffi
Safari-18.0   Macos-15     curl_cffi
Safari-18.4   Macos-15     curl_cffi
Safari-26.0   Macos-26     curl_cffi
Chrome-99     Windows-10   curl_cffi
Chrome-100    Windows-10   curl_cffi
Chrome-101    Windows-10   curl_cffi
Chrome-104    Windows-10   curl_cffi
Chrome-107    Windows-10   curl_cffi
Chrome-110    Windows-10   curl_cffi
Chrome-116    Windows-10   curl_cffi
Chrome-119    Macos-14     curl_cffi
Chrome-120    Macos-14     curl_cffi
Chrome-123    Macos-14     curl_cffi
Chrome-124    Macos-14     curl_cffi
Chrome-131    Macos-14     curl_cffi
Chrome-133    Macos-15     curl_cffi
Chrome-136    Macos-15     curl_cffi
```

I had this same issue some time ago but it is fixed since curl impersonate was updated.
