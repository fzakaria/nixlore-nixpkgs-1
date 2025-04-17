From: "fboundp" <fboundp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: toast notifications fail or crash on macOS
Date: Thu, 17 Apr 2025 23:50:28 +0000
Message-ID: <397866.c2814215889@nixpkgs.nixlore.dev>
In-Reply-To: <397866@nixpkgs.nixlore.dev>
References: <397866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397866#issuecomment-2814215889
X-GitHub-Login: fboundp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix like so

```
@@ -112,7 +114,8 @@ rustPlatform.buildRustPackage rec {
       cp -r assets/macos/WezTerm.app "$OUT_APP"
       rm $OUT_APP/*.dylib
       cp -r assets/shell-integration/* "$OUT_APP"
-      ln -s $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"
+      mv $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"
+      ln -s "$OUT_APP"/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$out/bin"
     '';

   passthru = {
```
