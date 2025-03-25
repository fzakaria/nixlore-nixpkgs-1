From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Tue, 25 Mar 2025 21:39:32 +0000
Message-ID: <388067.rc2012978462@nixpkgs.nixlore.dev>
In-Reply-To: <388067.r2715272805@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.r2715272805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r2012978462
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/paths.diff b/pkgs/servers/nextcloud/packages/apps/paths.diff
> @@ -0,0 +1,40 @@
> [...]
> ++          case "memories.vod.path":
> ++            $config->setSystemValue($key, @go-vod@);
> ++            return;
> ++        }
> ++
> +         // Check if the key is valid
> +         if (!\array_key_exists($key, self::DEFAULTS)) {
> +             throw new \InvalidArgumentException("Invalid system config key: {$key}");

Missing quotes and `Undefined variable $config` at this point, doing it this way does not signal to the end user that their setting change will not be honored.


I would still suggest doing it with the in_array

```suggestion
@@ -154,6 +160,10 @@
      */
     public static function set(string $key, mixed $value): void
     {
+        if ( in_array($key, array( "memories.exiftool", "memories.vod.ffmpeg", "memories.vod.ffprobe", "memories.vod.path")) ){
+            throw new \InvalidArgumentException("Cannot set nix-managed key: {$key}");
+        }
+
         // Check if the key is valid
         if (!\array_key_exists($key, self::DEFAULTS)) {
             throw new \InvalidArgumentException("Invalid system config key: {$key}");

```
