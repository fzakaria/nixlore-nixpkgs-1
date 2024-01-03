From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeplane: 1.9.14 -> 1.11.8
Date: Wed, 03 Jan 2024 14:38:18 +0000
Message-ID: <275479.rc1440527296@nixpkgs.nixlore.dev>
In-Reply-To: <275479.patch.ba7a904f9f28@nixpkgs.nixlore.dev>
References: <275479@nixpkgs.nixlore.dev> <275479.patch.ba7a904f9f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275479#discussion_r1440527296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -43,80 +66,88 @@ let
> [...]
> +  ];
>  
>    buildPhase = ''
> -    mkdir -p -- ./freeplane/build/emoji/{txt,resources/images}
> -    cp ${emoji}/emoji/txt/emojilist.txt ./freeplane/build/emoji/txt/emojilist.txt
> -    cp -r ${emoji}/resources/images/emoji ./freeplane/build/emoji/resources/images/emoji
> -    GRADLE_USER_HOME=$PWD gradle -Dorg.gradle.java.home=${jdk} --no-daemon --offline --init-script ${gradleInit} -x test -x :freeplane:downloadEmoji build
> +    mkdir -p -- ./freeplane/build

```suggestion
    mkdir -p freeplane/build
```
nit
