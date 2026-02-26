From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug] `protonmail-desktop`: segfault on open
Date: Thu, 26 Feb 2026 17:14:54 +0000
Message-ID: <365156.c3968006284@nixpkgs.nixlore.dev>
In-Reply-To: <365156@nixpkgs.nixlore.dev>
References: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156#issuecomment-3968006284
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some digging here.

Issue is caused by `screen.getCursorScreenPoint()` segfaulting during the initial window bounds calculation: https://github.com/electron/electron/issues/41559

The fix is trivial:

```diff
--- a/applications/inbox-desktop/src/store/boundsStore.ts
+++ b/applications/inbox-desktop/src/store/boundsStore.ts
@@ -61,7 +61,7 @@ export const getWindowBounds = (): WindowBounds => {

     if (windowBounds.x === DEFAULT_WINDOW_BOUNDS.x || windowBounds.y === DEFAULT_WINDOW_BOUNDS.y) {
-        const { workArea } = screen.getDisplayNearestPoint(screen.getCursorScreenPoint());
+        const { workArea } = screen.getPrimaryDisplay();
         windowBounds.x = Math.round(workArea.x + workArea.width / 2 - windowBounds.width / 2);
         windowBounds.y = Math.round(workArea.y + workArea.height / 2 - windowBounds.height / 2);
     }
```

I opened a support ticket with the above info, so hopefully this gets resolved upstream soon.

In the meantime, running:

```
> nix run nixpkgs#protonmail-desktop -- --ozone-platform=x11
```

once should populate the "windowBounds" field at `~/.config/Proton\ Mail/config.json`, so future Wayland runs will work.
