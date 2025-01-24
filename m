From: "thytom" <thytom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gcc-arm-embedded-13
Date: Fri, 24 Jan 2025 21:33:00 +0000
Message-ID: <363902.c2613414480@nixpkgs.nixlore.dev>
In-Reply-To: <363902@nixpkgs.nixlore.dev>
References: <363902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363902#issuecomment-2613414480
X-GitHub-Login: thytom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a `grep` of the downloaded package to find the culprit is `share/info/porting.info`:
```
18:START-INFO-DIR-ENTRY
19:START-INFO-DIR-ENTRY
21:END-INFO-DIR-ENTRY
22:END-INFO-DIR-ENTRY
```

These files are generated afaik and there appears to have been a mistake in building them where these lines have been duplicated, which is not valid, causing `install-info` to fail later on in the system build.

I imagine this doesn't affect `nix-shell` because the `system-path` derivation isn't executed in that case.

I was able to get the package working in the interim by overlaying the following patch file:

```
--- a/share/info/porting.info
+++ b/share/info/porting.info
@@ -16,9 +16,7 @@ a permission notice identical to this one.
 manual into another language, under the above conditions for modified
 versions.
 START-INFO-DIR-ENTRY
-START-INFO-DIR-ENTRY
 * Embed with GNU: (porting-).         Embed with GNU
-END-INFO-DIR-ENTRY
 END-INFO-DIR-ENTRY
 
    Copyright (C) 1993, 1994, 1995 Cygnus Support
```

Happy to share how I did the overlay since it took my newbie head a long time to get it working, but it's not relevant to the issue at hand so I'll leave it out for now.
