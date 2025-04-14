From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huion-switcher: init at 0.5.0
Date: Mon, 14 Apr 2025 01:51:00 +0000
Message-ID: <397629.rc2041294387@nixpkgs.nixlore.dev>
In-Reply-To: <397629.rc2041285139@nixpkgs.nixlore.dev>
References: <397629@nixpkgs.nixlore.dev> <397629.rc2041285139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397629#discussion_r2041294387
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huion-switcher/package.nix b/pkgs/by-name/hu/huion-switcher/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    substituteInPlace "80-huion-switcher.rules" --replace-fail \
> +      "IMPORT{program}=\"huion-switcher " \
> +      "IMPORT{program}=\"$out/bin/huion-switcher "
> +
> +    install -Dm 0644 -t "$out/lib/udev/rules.d" "80-huion-switcher.rules"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

added
