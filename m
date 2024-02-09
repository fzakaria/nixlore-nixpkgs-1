From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensoundmeter: init at 1.3
Date: Fri, 09 Feb 2024 21:24:50 +0000
Message-ID: <287443.rc1484817389@nixpkgs.nixlore.dev>
In-Reply-To: <287443.r1873219876@nixpkgs.nixlore.dev>
References: <287443@nixpkgs.nixlore.dev> <287443.r1873219876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287443#discussion_r1484817389
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/opensoundmeter/default.nix b/pkgs/applications/audio/opensoundmeter/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    install OpenSoundMeter -Dt $out/bin
> +    install OpenSoundMeter.desktop -m444 -Dt $out/share/applications
> +    install icons/white.png -m444 -D $out/share/icons/OpenSoundMeter.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Can you add meta.mainProgram?:
https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram
