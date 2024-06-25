From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-gtk: 3.2.5 -> 3.7.6
Date: Tue, 25 Jun 2024 15:06:49 +0000
Message-ID: <318137.rc1653009725@nixpkgs.nixlore.dev>
In-Reply-To: <318137.rc1651530314@nixpkgs.nixlore.dev>
References: <318137@nixpkgs.nixlore.dev> <318137.rc1651530314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318137#discussion_r1653009725
X-GitHub-Login: JohnRTitor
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

Using `with` in a small scope like this is acceptable, just don't use it at the top level of a module where it can conflict.
