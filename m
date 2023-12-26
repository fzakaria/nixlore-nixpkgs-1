From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: fix build on x86_64-darwin
Date: Tue, 26 Dec 2023 20:18:56 +0000
Message-ID: <276925.rc1436601114@nixpkgs.nixlore.dev>
In-Reply-To: <276925.rc1436599228@nixpkgs.nixlore.dev>
References: <276925@nixpkgs.nixlore.dev> <276925.rc1436599228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276925#discussion_r1436601114
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -355,6 +355,13 @@ stdenv.mkDerivation (finalAttrs: {
>          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/814178f92647be2411516bbb82f48532373d2554";
>          hash = "sha256-FQV9/PiarPXCm45ldtCsxGHjlrriL8DKpn1LaKJ8owI=";
>        }
> +    )
> +    ++ (lib.optional (stdenv.isDarwin && lib.versionAtLeast version "6.1" && lib.versionOlder version "6.2")

I can make it unconditional, but it will cause a ton of rebuilds on Linux. Unless staging-next hasn’t made much progress, or causing unnecessary rebuilds isn’t an issue here, would it be better to do a follow up PR against staging with to make it apply unconditionally?
