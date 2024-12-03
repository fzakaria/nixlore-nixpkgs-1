From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Tue, 03 Dec 2024 15:17:41 +0000
Message-ID: <344225.rc1867921581@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1852972920@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1852972920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1867921581
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    cp -a . $out
> +
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +    ln -s $out/resources/images/tool/dbvis-icon128x128.png \
> +      $out/share/icons/hicolor/128x128/apps/dbvisualizer.png
> +
> +    ln -s $out/dbvis $out/bin/
> +    wrapProgram $out/bin/dbvis --set INSTALL4J_JAVA_HOME ${temurin-jre-bin-17}

I should have checked sooner... If I replace `ln -s` with `mv` then the application does not run. Instead it tells me ``Error: could not open `/nix/store/cc5g4sinkrghiacmwsjvgkafwzyq5mv2-dbvisualizer-24.2.4/bin/java9-args'``.

So it is what I initially feared: it uses relative paths from the executable to refer to some files. While I could also move `java9-args` to be under `bin/`, and that does solve the problem.

However, then I start getting `java.lang.ClassNotFoundException`s, which means it definitely uses relative paths for more things.
