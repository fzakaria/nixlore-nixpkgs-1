From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_corretto{11,17,21}:_{11.0.25.9.1,17.0.13.11.1,2?= =?utf-8?q?1.0.5.11.1}_->_{11.0.2=E2=80=A6?=
Date: Sat, 22 Mar 2025 17:55:22 +0000
Message-ID: <392159.rc2008828111@nixpkgs.nixlore.dev>
In-Reply-To: <392159.patch.c666c5613a0e@nixpkgs.nixlore.dev>
References: <392159@nixpkgs.nixlore.dev> <392159.patch.c666c5613a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392159#discussion_r2008828111
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -18,12 +18,13 @@
> [...]
> -  pname = "corretto";
> -in
>  # The version scheme is different between OpenJDK & Corretto.
>  # See https://github.com/corretto/corretto-17/blob/release-17.0.8.8.1/build.gradle#L40
>  # "major.minor.security.build.revision"
> +let
> +  majorVersion = builtins.head (lib.strings.splitString "." version); # same as "featureVersion" for OpenJDK
> +  pname = "corretto${majorVersion}";

now:
```
corretto21> Running phase: unpackPhase
corretto21> unpacking source archive /nix/store/k4k56v1h98ia4hh0bhma2imsqs1pkr8f-source
corretto21> source root is source
```
before:
```
corretto> Running phase: unpackPhase
corretto> unpacking source archive /nix/store/k4k56v1h98ia4hh0bhma2imsqs1pkr8f-source
corretto> source root is source
```
