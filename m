From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Wed, 16 Apr 2025 10:43:33 +0000
Message-ID: <386708.c2809182782@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#issuecomment-2809182782
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently thinking of this patch

Diff
```diff
diff --git a/electron/events/journal.js b/electron/events/journal.js
index 28d9481..9a7e510 100644
--- a/electron/events/journal.js
+++ b/electron/events/journal.js
@@ -5,12 +5,17 @@ const ships = require('../data/json/ships.json');
 let currentWatcher = null;
 
 function readJournalDir() {
-    return path.join(
-        process.env.HOME || process.env.USERPROFILE || '',
-        'Saved Games',
-        'Frontier Developments',
-        'Elite Dangerous'
-    );
+    if (process.env.TRAKKR_CUSTOM_JOURNAL_LOCATION) {
+        return process.env.TRAKKR_CUSTOM_JOURNAL_LOCATION;
+    }
+    else {
+        return path.join(
+            process.env.HOME || process.env.USERPROFILE || '',
+            'Saved Games',
+            'Frontier Developments',
+            'Elite Dangerous'
+        );
+    }
 }
 
 function sortJournal() {
```
This should preserve the default options if `CUSTOM_JOURNAL_LOCATION` isn't set.
