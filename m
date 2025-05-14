From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Wed, 14 May 2025 13:30:04 +0000
Message-ID: <404158.rc2088955687@nixpkgs.nixlore.dev>
In-Reply-To: <404158.rc2088762285@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.rc2088762285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2088955687
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it/package.nix b/pkgs/by-name/pl/plant-it/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    install -Dm644 target/plant-it-*.jar $out/share/plant-it/plant-it.jar
> +
> +    makeBinaryWrapper ${jdk21_headless}/bin/java $out/bin/plant-it --add-flags "-jar $out/share/plant-it/plant-it.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  doCheck = true; # An integration test requires an Internet access, and therefore breaks sandbox mode

I missed that one, fixed in the next commit.
Thanks!
