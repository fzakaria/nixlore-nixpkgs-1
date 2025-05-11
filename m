From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 11 May 2025 14:07:05 +0000
Message-ID: <404158.rc2083533815@nixpkgs.nixlore.dev>
In-Reply-To: <404158.rc2083519023@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.rc2083519023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2083533815
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it/package.nix b/pkgs/by-name/pl/plant-it/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    install -Dm644 target/plant-it-*.jar $out/share/plant-it/plant-it.jar
> +
> +    makeBinaryWrapper ${jdk21_headless}/bin/java $out/bin/plant-it --add-flags "-jar $out/share/plant-it/plant-it.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  doCheck = false; # An integration test requires an Internet access, and therefore breaks sandbox mode

I found a way to single the test out. I'm pushing my changes.
