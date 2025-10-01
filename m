From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Wed, 01 Oct 2025 17:26:22 +0000
Message-ID: <402179.c3357379512@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3357379512
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't work. Not sure if curl-cffi is automatically pulled because it's [listed as an optional dependency](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/yt/yt-dlp/package.nix#L57), maybe @SuperSandro2000 and @FlameFlag can clarify on that. All "optional dependencies" should always be pulled anyway, because users might need them.

I also tried installing everything related
```
  environment.systemPackages = with pkgs; [
    curl-impersonate
    curl-impersonate-ff
    curl-impersonate-chrome
    python313Packages.curl-cffi
    python312Packages.curl-cffi
  ];
```
but I still get
```
$ yt-dlp --list-impersonate-targets
[info] Available impersonate targets
Client    OS   Source
--------------------------------------------
Tor       -    curl_cffi>=0.11 (unavailable)
Edge      -    curl_cffi (unavailable)
Firefox   -    curl_cffi>=0.10 (unavailable)
Safari    -    curl_cffi (unavailable)
Chrome    -    curl_cffi (unavailable)
```
