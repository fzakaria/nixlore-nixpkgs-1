From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servarr-ffmpeg: drop
Date: Sat, 12 Dec 2026 18:22:32 +0000
Message-ID: <598761.r6314619492@nixpkgs.nixlore.dev>
In-Reply-To: <598761@nixpkgs.nixlore.dev>
References: <598761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598761#pullrequestreview-6314619492
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems all good. Please however fix the ordering like @coolcuber already mentioned:

```
   sequoia-sqop = sequoia-sop; # Added 2026-01-23
-  serverless = throw "'serverless' has been removed because version 3.x is unmaintained upstream and vulnerable, and version 4.x lacks a suitable binary or source download."; # Added 2025-11-22
   servarr-ffmpeg = throw "servarr-ffmpeg has been removed due to lack of maintenance"; # Added 2026-12-07
+  serverless = throw "'serverless' has been removed because version 3.x is unmaintained upstream and vulnerable, and version 4.x lacks a suitable binary or source download."; # Added 2025-11-22
   session-desktop-appimage = throw "'session-desktop-appimage' has been renamed to/replaced by 'session-desktop'"; # Converted to throw 2025-10-27

```

Thanks :)
