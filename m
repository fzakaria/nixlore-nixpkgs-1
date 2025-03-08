From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Sat, 08 Mar 2025 17:31:22 +0000
Message-ID: <387294.c2708407754@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2708407754
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This small change fixes it:
```patch
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index f0d84e9d2692..19777b11b584 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -64,6 +64,9 @@ in
     hash = info.chromium_npm_hash;
   };

+  # needed for header generation in electron 35 and above
+  env.ELECTRON_OUT_DIR = "Release";
+
   src = null;

   patches =
```

(though this would rebuild all versions, so we should probably only do this conditionally)
