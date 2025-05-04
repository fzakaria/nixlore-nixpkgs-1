From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Sun, 04 May 2025 17:35:42 +0000
Message-ID: <400661.c2849331551@nixpkgs.nixlore.dev>
In-Reply-To: <400661@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#issuecomment-2849331551
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `unset QT_QPA_PLATFORM QT_STYLE_OVERRIDE` to fix this. If people are certain that they want this set to something, overriding extraEnv should still works:

```nix
plex-desktop.override {
  extraEnv = { QT_QPA_PLATFORM="wayland"; };
}
```

Reproduced with `QT_STYLE_OVERRIDE=gtk result/bin/plex-htpc` and this now no longer causes plex to crash as before.
