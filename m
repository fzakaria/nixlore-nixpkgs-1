From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Fri, 04 Apr 2025 09:56:18 +0000
Message-ID: <388067.rc2028494221@nixpkgs.nixlore.dev>
In-Reply-To: <388067.rc2028187301@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.rc2028187301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r2028494221
X-GitHub-Login: SuperSandro2000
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

I really do not want to do that and fill the log app with more logs that are not actionable. I already have way to much noise in there which just exists.

We already have some options which are fixed by nextcloud and reverted on restart. We maybe need to write that somewhere down.

Also when just changing the setting in the admin UI there is no feedback that the request failed. It is logged in the browser console and in the log app.
