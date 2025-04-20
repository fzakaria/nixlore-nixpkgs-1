From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-bin: enable for darwin
Date: Sun, 20 Apr 2025 04:08:26 +0000
Message-ID: <400246.rc2051629810@nixpkgs.nixlore.dev>
In-Reply-To: <400246.rc2051629659@nixpkgs.nixlore.dev>
References: <400246@nixpkgs.nixlore.dev> <400246.rc2051629659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400246#discussion_r2051629810
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -39,6 +40,7 @@ let
>      i686-linux = "linux-i686";
>      x86_64-linux = "linux-x86_64";
>      aarch64-linux = "linux-aarch64";
> +    aarch64-darwin = "mac";

Yes! I will update. I will also check what's with the `devedition`. Marking as draft for now.

```
$ otool -L result/Applications/Firefox.app/Contents/MacOS/.firefox-old
result/Applications/Firefox.app/Contents/MacOS/.firefox-old (architecture x86_64):
	@rpath/libmozglue.dylib (compatibility version 1.0.0, current version 1.0.0)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 2420.0.0)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 1700.255.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
result/Applications/Firefox.app/Contents/MacOS/.firefox-old (architecture arm64):
	@rpath/libmozglue.dylib (compatibility version 1.0.0, current version 1.0.0)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 2420.0.0)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 1700.255.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
```
