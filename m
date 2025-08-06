From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 23:43:06 +0000
Message-ID: <419337.rc2258540139@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.ab7460070860@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.ab7460070860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2258540139
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json

You currently have a merge conflict on this file because of #431252 and #431252 will follow shortly when the periodic `master` -> `staging-next` merge runs in like 30 minutes.

This is expected, M139 was just released. I don't think M139 will bump `gn` a second time, so we should be good for a month.
`electron_38`, which is based on M140, will follow in around a month too.

That should be enough time to spare us merge conflicts as part of this staging cycle because of this change.

Here are the resulting `version`, `rev` and `hash` for both `chromium` and `ungoogled-chromium` when solving the merge conflict:

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index eb1b32f6892f..247059e54d1b 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -12,8 +12,9 @@
         "hash": "sha256-UouvzNFStYScnyfIJcz1Om7cDhC7EyShZQ/Icu73BPo="
       },
       "gn": {
+        "version": "0-unstable-2025-06-19",
         "rev": "97b68a0bb62b7528bc3491c7949d6804223c2b82",
-        "hash": "sha256-m+z10s40Q/iYcoMw3o/+tmhIdqHMsYJjdGabHrK/aqo="
+        "hash": "sha256-9SxC/nXBjr2EYVM3fchgGUxgaf6W3MJziLUO1HvlmSk="
       },
       "npmHash": "sha256-R2gOpfPOUAmnsnUTIvzDPHuHNzL/b2fwlyyfTrywEcI="
     },
@@ -809,8 +810,9 @@
         "hash": "sha256-UouvzNFStYScnyfIJcz1Om7cDhC7EyShZQ/Icu73BPo="
       },
       "gn": {
+        "version": "0-unstable-2025-06-19",
         "rev": "97b68a0bb62b7528bc3491c7949d6804223c2b82",
-        "hash": "sha256-m+z10s40Q/iYcoMw3o/+tmhIdqHMsYJjdGabHrK/aqo="
+        "hash": "sha256-9SxC/nXBjr2EYVM3fchgGUxgaf6W3MJziLUO1HvlmSk="
       },
       "ungoogled-patches": {
         "rev": "139.0.7258.66-1",
```
