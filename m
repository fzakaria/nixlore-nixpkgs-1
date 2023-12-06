From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar-pulseaudio-control: init at 3.1.1
Date: Wed, 06 Dec 2023 23:04:49 +0000
Message-ID: <272565.rc1418082216@nixpkgs.nixlore.dev>
In-Reply-To: <272565.patch.2e07fed5a92f@nixpkgs.nixlore.dev>
References: <272565@nixpkgs.nixlore.dev> <272565.patch.2e07fed5a92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272565#discussion_r1418082216
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mainProgram = "pulseaudio-control";
> +    description = "Polybar module to control PulseAudio devices";
> +    homepage = "https://github.com/marioortizmanero/polybar-pulseaudio-control";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ benlemasurier ];
> +  };
> +}

Does this derivation exist for the sole reason of adding these runtime inputs, and renaming the command? In that case, I think `makeWrapper` would be a better solution.
