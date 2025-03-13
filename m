From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: add meta.platforms
Date: Thu, 13 Mar 2025 15:11:26 +0000
Message-ID: <389261.c2721614254@nixpkgs.nixlore.dev>
In-Reply-To: <389261@nixpkgs.nixlore.dev>
References: <389261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389261#issuecomment-2721614254
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `meta.platforms` attribute for verapdf is automatically set to `maven.meta.platforms` through `maven.buildMavenPackage` (see [this line in build-maven-package.nix](https://github.com/NixOS/nixpkgs/blob/ae32a3f2fdc59c3855400a23d63d956024614a7a/pkgs/by-name/ma/maven/build-maven-package.nix#L103)).

Following this dependency chain: `maven.meta.platforms` derives from `jdk_headless.meta.platforms`, which is defined generically for all OpenJDK versions in [pkgs/development/compilers/openjdk/generic.nix](https://github.com/NixOS/nixpkgs/blob/ae32a3f2fdc59c3855400a23d63d956024614a7a/pkgs/development/compilers/openjdk/generic.nix).

If nixpkgs has darwin support for maven, wouldn't it be more appropriate to adjust `meta.platforms` for maven directly?
