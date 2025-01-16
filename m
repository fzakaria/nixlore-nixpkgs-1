From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Thu, 16 Jan 2025 13:47:31 +0000
Message-ID: <366929.rc1918587404@nixpkgs.nixlore.dev>
In-Reply-To: <366929.rc1899433300@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev> <366929.rc1899433300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#discussion_r1918587404
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -100,6 +103,8 @@ rec {
>            makeWrapper ${java}/bin/java $out/bin/gradle \
>              ${varDefs}
>              --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain${toolchain.property}"
> +
> +          echo "${toolchain.paths}" > $out/lib/gradle/gradle.properties

If everything works either way, I suppose we won’t need the condition.
