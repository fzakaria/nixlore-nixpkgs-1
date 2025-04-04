From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Fri, 04 Apr 2025 10:08:17 +0000
Message-ID: <388067.rc2028520776@nixpkgs.nixlore.dev>
In-Reply-To: <388067.rc2028187301@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.rc2028187301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r2028520776
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories-paths.diff b/pkgs/servers/nextcloud/packages/apps/memories-paths.diff
> @@ -0,0 +1,31 @@
> [...]
> +@@ -154,6 +161,12 @@ public static function get(string $key, mixed $default = null): mixed
> +      */
> +     public static function set(string $key, mixed $value): void
> +     {
> ++        // Ignore those paths and always use the nix paths.
> ++        // We cannot return a proper error message except a 500 here without changing the code to much.
> ++        if (in_array($key, array("memories.exiftool", "memories.vod.ffmpeg", "memories.vod.ffprobe", "memories.vod.path"))) {
> ++            return;

There is a small popup

![image](https://github.com/user-attachments/assets/18a862f8-8a6d-48c1-a818-0da3f1fc902f)

I don't thing the popup will show if you just do return. And it only logs a message when you do an edit in the settings, which is almost never.
