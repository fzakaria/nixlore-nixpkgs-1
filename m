From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 09 Nov 2024 22:19:25 +0000
Message-ID: <351790.rc1835536733@nixpkgs.nixlore.dev>
In-Reply-To: <351790.rc1835433118@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.rc1835433118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1835536733
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix

Yes, this must be the new SDK. I rebased your PR as soon as I heard it went live and found the issue that way.

Fontconfig already picks up system fonts (assuming makeFontsConf is still fully functional, there were some accidents there apparently!) so I figure we should avoid the breaking change for now, this close to release, even though it requires a hack (the variable tricks configure into thinking the test result is already in the cache).

The ideal solution is to find an equivalent of `FONTCONFIG_FILE` for Cocoa, of course.
