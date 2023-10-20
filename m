From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Fri, 20 Oct 2023 13:13:16 +0000
Message-ID: <262188.rc1366959259@nixpkgs.nixlore.dev>
In-Reply-To: <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev> <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#discussion_r1366959259
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter3/change-flutter-root.patch b/pkgs/development/compilers/flutter/patches/flutter3/change-flutter-root.patch
> @@ -0,0 +1,20 @@
> [...]
> + # and `//bin/dart`). PROG_NAME and BIN_DIR should already be set by those
> + # entrypoints.
> + function shared::execute() {
> +-  export FLUTTER_ROOT="$(cd "${BIN_DIR}/.." ; pwd -P)"
> ++  if [[ -z $FLUTTER_HOME ]]; then
> ++    export FLUTTER_ROOT="$(cd "${BIN_DIR}/.." ; pwd -P)"
> ++  else
> ++    export FLUTTER_ROOT=$FLUTTER_HOME

What is this used for? And where do we set FLUTTER_HOME?
