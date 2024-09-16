From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 01:51:04 +0000
Message-ID: <341856.rc1760447767@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760435386@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760435386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760447767
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mv usr/* opt $out/
> +    substituteInPlace $out/bin/muse-sounds-manager --replace-fail /opt/ $out/opt/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Manage MuseScore Libraries";

It seems that MuseScore authors use "Muse Sounds" as the name of the library: https://musescore.org/en/handbook/4/installing-muse-sounds . "Muse Hub Sounds" would be a non-existent name. I could change the description to "Manage Muse Sounds (Muse Hub) libraries for MuseScore"
