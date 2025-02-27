From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Thu, 27 Feb 2025 17:18:50 +0000
Message-ID: <383115.rc1974024430@nixpkgs.nixlore.dev>
In-Reply-To: <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1974024430
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -125,8 +125,8 @@ stdenv.mkDerivation rec {
>    gradleUpdateScript = ''
>      runHook preBuild
>  
> -    gradle nixDownloadDeps -Dos.arch=amd64
> -    gradle nixDownloadDeps -Dos.arch=aarch64
> +    gradle --write-verification-metadata sha256 -Dos.arch=amd64

Would it also make sense to use the help task for these explicit calls to gradle?
