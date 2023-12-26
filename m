From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: fix build on x86_64-darwin
Date: Tue, 26 Dec 2023 20:13:22 +0000
Message-ID: <276925.rc1436599228@nixpkgs.nixlore.dev>
In-Reply-To: <276925.patch.38da7ef8cdf8@nixpkgs.nixlore.dev>
References: <276925@nixpkgs.nixlore.dev> <276925.patch.38da7ef8cdf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276925#discussion_r1436599228
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ++ (lib.optional (lib.versionAtLeast version "6.1" && lib.versionOlder version "6.2")
```
otherwise we likely notice it late when the patch doesn't apply anymore
