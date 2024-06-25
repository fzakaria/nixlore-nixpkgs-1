From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-gtk: 3.2.5 -> 3.7.6
Date: Tue, 25 Jun 2024 14:57:09 +0000
Message-ID: <318137.rc1652993725@nixpkgs.nixlore.dev>
In-Reply-To: <318137.rc1651530314@nixpkgs.nixlore.dev>
References: <318137@nixpkgs.nixlore.dev> <318137.rc1651530314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318137#discussion_r1652993725
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -46,12 +46,12 @@ stdenv.mkDerivation {
> [...]
> +  meta = {
>      description = "GTK frontend for gpu-screen-recorder.";
>      mainProgram = "gpu-screen-recorder-gtk";
>      homepage = "https://git.dec05eba.com/gpu-screen-recorder-gtk/about/";
> -    license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ babbaj ];
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.babbaj ];

Regarding this, I also like that syntax more that what I did, but there are issues and conversations to minimize use of `with`. For example this: #292468 .
Since there is only one maintaner for now, as I understand it's better not to use it, am I missing something?
