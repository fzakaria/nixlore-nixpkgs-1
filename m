From: "jgarvin" <jgarvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Fri, 04 Jul 2025 01:54:31 +0000
Message-ID: <402179.c3034176068@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3034176068
X-GitHub-Login: jgarvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try the latest `unstablePkgs.yt-dlp` it still doesn't work though the error message is different now

```
ERROR: [vimeo] 1031249640: Unable to download webpage: Impersonating chrome133a is not supported (caused by TransportError('Impersonating chrome133a is not supported'))
```

I had a friend confirm the URL I was trying does work on a non-nixos distro. Note I just gave yt-dlp the URL and didn't request any specific impersonation, it seems to be defaulting to something that it can't do.

If you ask yt-dlp to list what it can impersonate it does have a nonempty list now though:

```
$ yt-dlp --list-impersonate-targets
[info] Available impersonate targets
Client        OS           Source
------------------------------------
Safari-17.2   Ios-17.2     curl_cffi
Safari-18.0   Ios-18.0     curl_cffi
Chrome-99     Android-12   curl_cffi
Chrome-131    Android-14   curl_cffi
Edge-99       Windows-10   curl_cffi
Edge-101      Windows-10   curl_cffi
Firefox-133   Macos-14     curl_cffi
Firefox-135   Macos-14     curl_cffi
Safari-15.3   Macos-14     curl_cffi
Safari-15.5   Macos-14     curl_cffi
Safari-17.0   Macos-14     curl_cffi
Safari-18.0   Macos-15     curl_cffi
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
```
