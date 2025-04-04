From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Fri, 04 Apr 2025 06:48:26 +0000
Message-ID: <388067.rc2028190009@nixpkgs.nixlore.dev>
In-Reply-To: <388067.patch.2bd9e401fd39@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.patch.2bd9e401fd39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r2028190009
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories-paths.diff b/pkgs/servers/nextcloud/packages/apps/memories-paths.diff
> @@ -0,0 +1,31 @@
> [...]
> +     {
> ++        switch ($key) {
> ++          case "memories.exiftool": return "@exiftool@";
> ++          case "memories.vod.ffmpeg": return "@ffmpeg@";
> ++          case "memories.vod.ffprobe": return "@ffprobe@";
> ++          case "memories.vod.path": return "@go-vod@";
> ++        }
> ++

```suggestion
@@ -124,6 +124,14 @@ class SystemConfig
      */
     public static function get(string $key, mixed $default = null): mixed
     {
+        switch ($key) {
+          case "memories.exiftool": return "@exiftool@";
+          case "memories.exiftool_no_local": return false;
+          case "memories.vod.ffmpeg": return "@ffmpeg@";
+          case "memories.vod.ffprobe": return "@ffprobe@";
+          case "memories.vod.path": return "@go-vod@";
+        }
+
```

We also need to fix `memories.exiftool_no_local` to prevent the memories from trying to use perl with the nonexistent exiftool we deleted form bin-ext
