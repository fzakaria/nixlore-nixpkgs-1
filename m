From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Thu, 09 May 2024 11:37:27 +0000
Message-ID: <310156.rc1595333891@nixpkgs.nixlore.dev>
In-Reply-To: <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1595333891
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    mkdir -p $out/bin
> +    makeWrapper ${temurin-jre-bin}/bin/java $out/bin/${pname} \
> +      --chdir $out/application \
> +      --set-default HALO_WORK_DIR "/var/lib/${pname}" \
> +      --set-default JVM_OPTS "-Xms256m -Xmx256m" \
> +      --set SPRING_CONFIG_LOCATION "optional:classpath:/;optional:file:\`\$HALO_WORK_DIR\`/" \
> +      --add-flags "-server \$JVM_OPTS" \
> +      --add-flags "org.springframework.boot.loader.launch.JarLauncher"

Not sure if these options should be hardcoded here. It's better to put them in a module.
