From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: build from source
Date: Sun, 28 Apr 2024 13:12:27 +0000
Message-ID: <306292.rc1582155929@nixpkgs.nixlore.dev>
In-Reply-To: <306292.patch.866e047b0b6b@nixpkgs.nixlore.dev>
References: <306292@nixpkgs.nixlore.dev> <306292.patch.866e047b0b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306292#discussion_r1582155929
X-GitHub-Login: Moredread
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

I guess this would fail on other platforms.  We should change meta.platforms to those two as well. Do you have an idea why the hash isn't the same? Are there sharedibs that are included into the jar?
