From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck: init at 5.8.0
Date: Fri, 03 Jan 2025 11:50:36 +0000
Message-ID: <357533.rc1901713381@nixpkgs.nixlore.dev>
In-Reply-To: <357533.patch.1766e85bdee0@nixpkgs.nixlore.dev>
References: <357533@nixpkgs.nixlore.dev> <357533.patch.1766e85bdee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357533#discussion_r1901713381
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/rundeck
> +    cp $src $out/share/rundeck/rundeck.war
> +
> +    mkdir -p $out/bin
> +    # Main rundeck executable
> +    makeWrapper ${jdk17}/bin/java $out/bin/rundeck \

```suggestion
    makeWrapper ${lib.getExe jdk17} $out/bin/rundeck \
```
