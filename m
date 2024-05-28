From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: unstable-2023-11-18 -> unstable-2024-05-21
Date: Tue, 28 May 2024 16:33:10 +0000
Message-ID: <315118.rc1617598015@nixpkgs.nixlore.dev>
In-Reply-To: <315118.rc1617430110@nixpkgs.nixlore.dev>
References: <315118@nixpkgs.nixlore.dev> <315118.rc1617430110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315118#discussion_r1617598015
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
> @@ -49,7 +51,7 @@ stdenv.mkDerivation {
>      mv $out/bin/gpu-screen-recorder $out/bin/.wrapped/
>      makeWrapper "$out/bin/.wrapped/gpu-screen-recorder" "$out/bin/gpu-screen-recorder" \
>      --prefix LD_LIBRARY_PATH : ${libglvnd}/lib \
> -    --prefix PATH : $out/bin
> +    --suffix PATH : $out/bin
>    '';
>  
>    meta = with lib; {

> It's apparently in bad form. I don't sway one way or the other, it's just most recent PRs I've seen/made they wanted this change done. https://github.com/NixOS/nixpkgs/pull/294383/files https://github.com/NixOS/rfcs/pull/120/files

Done.
But instead of `with lib.maintainers`, I used `lib.maintainers.xxx` as there is only one maintainer.
