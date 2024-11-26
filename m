From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopToDarwinBundle: fix 16x, 32x app icons
Date: Tue, 26 Nov 2024 19:45:17 +0000
Message-ID: <358247.rc1859139111@nixpkgs.nixlore.dev>
In-Reply-To: <358247.rc1859023666@nixpkgs.nixlore.dev>
References: <358247@nixpkgs.nixlore.dev> <358247.rc1859023666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358247#discussion_r1859139111
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -107,11 +108,27 @@ convertIconTheme() {
> [...]
> +            convertIfUnsupportedIcon "$out" "$iconSize" "$scale"
>          else
>              return 1
>          fi
>      }
>  
> +    # macOS does not correctly display 16x and 32x png icons on app bundles
> +    # they need to be converted to rgb+mask (argb is supported only from macOS 11)

It would only be a matter of:
```
diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
index 4fbef4baa512..6790754f740a 100644
--- a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
+++ b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
@@ -115,15 +115,15 @@ convertIconTheme() {
     }
 
     # macOS does not correctly display 16x and 32x png icons on app bundles
-    # they need to be converted to rgb+mask (argb is supported only from macOS 11)
+    # they need to be converted to argb
     function convertIfUnsupportedIcon() {
         local -r in=$1
         local -r iconSize=$2
         local -r scale=$3
-        local -r out=${in%.png}.rgb
+        local -r out=${in%.png}.argb
 
         if [[ ($scale -eq 1) && ($iconSize -eq 32 || $iconSize -eq 16) ]]; then
-            echo "desktopToDarwinBundle: converting ${iconSize}x icon to rgb" >&2
+            echo "desktopToDarwinBundle: converting ${iconSize}x icon to argb" >&2
             icnsutil convert "$out" "$in"
             rm "$in"
         fi
```

This would be the result:
![relikd github io_icnsutil_html_viewer html](https://github.com/user-attachments/assets/4f46fa41-7ad1-47a6-ad32-9325a655fe4d)
