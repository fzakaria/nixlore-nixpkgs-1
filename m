From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: unstable-2023-11-18 -> unstable-2024-05-21
Date: Tue, 28 May 2024 15:24:12 +0000
Message-ID: <315118.rc1617506039@nixpkgs.nixlore.dev>
In-Reply-To: <315118.rc1617430110@nixpkgs.nixlore.dev>
References: <315118@nixpkgs.nixlore.dev> <315118.rc1617430110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315118#discussion_r1617506039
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

Why? As far as I see most packages follow that syntax as a standard to avoid duplication of `lib.xxx`
