From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-electron: init at 1.1.1
Date: Tue, 03 Jun 2025 21:28:54 +0000
Message-ID: <413696.rc2124961683@nixpkgs.nixlore.dev>
In-Reply-To: <413696.rc2124910502@nixpkgs.nixlore.dev>
References: <413696@nixpkgs.nixlore.dev> <413696.rc2124910502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413696#discussion_r2124961683
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsapp-electron/package.nix b/pkgs/by-name/wh/whatsapp-electron/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      --dir \
> +      -c.electronDist=${if stdenv.hostPlatform.isDarwin then "." else electron.dist} \
> +      -c.electronVersion=${electron.version}
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out/share/lib/whatsapp-electron"

From what I can see, more or less all electron apps do something different, I will take your advice and move it!
