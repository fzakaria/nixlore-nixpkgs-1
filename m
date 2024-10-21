From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: cleanup old throw aliases
Date: Mon, 21 Oct 2024 17:38:28 +0000
Message-ID: <350289.rc1809232936@nixpkgs.nixlore.dev>
In-Reply-To: <350289.rc1809228814@nixpkgs.nixlore.dev>
References: <350289@nixpkgs.nixlore.dev> <350289.rc1809228814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350289#discussion_r1809232936
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -620,9 +446,7 @@ mapAliases {
>    gnome-hexgl = throw "'gnome-hexgl' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
>    gnome-passwordsafe = gnome-secrets; # added 2022-01-30
>    gnome_mplayer = throw "'gnome_mplayer' has been removed due to lack of maintenance upstream. Consider using 'celluloid' instead"; # Added 2024-09-14
> -  gnome-mpv = throw "'gnome-mpv' has been renamed to/replaced by 'celluloid'"; # Converted to throw 2023-09-10
>    gnome-resources = resources; # added 2023-12-10
> -  gnome_user_docs = throw "'gnome_user_docs' has been renamed to/replaced by 'gnome-user-docs'"; # Converted to throw 2023-09-10
>  
>    gnuradio-with-packages = gnuradio3_7.override {

Yeah, sorry, jumped the gun because I trusted our tooling and wasn’t sure how to exhaustively test `aliases.nix` eval locally (and forgot that `nixpkgs-vet` catches eval errors fast these days). My bad. It’s being fixed in https://github.com/NixOS/nixpkgs/pull/350291.
