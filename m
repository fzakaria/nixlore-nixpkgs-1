From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: build from source
Date: Sun, 28 Apr 2024 15:24:09 +0000
Message-ID: <306292.rc1582201063@nixpkgs.nixlore.dev>
In-Reply-To: <306292.rc1582155929@nixpkgs.nixlore.dev>
References: <306292@nixpkgs.nixlore.dev> <306292.rc1582155929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306292#discussion_r1582201063
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -1,49 +1,93 @@
> [...]
>  
> +  mvnParameters = toString [
> +    "-Dorg.slf4j.simpleLogger.log.org.apache.maven.cli.transfer.Slf4jMavenTransferListener=warn"
> +    "-Dmaven.test.skip=true"
> +    {
> +      x86_64-linux = "-Plinux_64bit";
> +      aarch64-linux = "-Plinux_arm_64bit";
> +    }.${stdenv.hostPlatform.system}

tbh, I haven't had a deeper look into this and I am not sure how to handle this properly for different architectures. Any suggestion welcome.

Is it acceptable to change:
```
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" "aarch64-linux" ];

```

Or completely remove `aarch64-linux`?
