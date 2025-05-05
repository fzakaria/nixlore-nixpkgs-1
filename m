From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Mon, 05 May 2025 18:02:59 +0000
Message-ID: <404187.rc2073925116@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.651995563844@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.651995563844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2073925116
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -1,39 +1,55 @@
> [...]
> +    mkdir -p $out/{bin,share/suwayomi-server}
> +    cp server/build/Suwayomi-Server-v${finalAttrs.version}.jar $out/share/suwayomi-server
>  
> -    makeWrapper ${jdk}/bin/java $out/bin/tachidesk-server \
> -      --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
> +    makeWrapper ${lib.getExe jdk} $out/bin/tachidesk-server \
> +      --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false" \
> +      --add-flags "-jar $out/share/Suwayomi-Server-v${finalAttrs.version}.jar"

Beware, the JAR file is in `$out/share/suwayomi-server/Suwayomi-Server-v${finalAttrs.version}.jar` (`suwayomi-server` folder is missing)
