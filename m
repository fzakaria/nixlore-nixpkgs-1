From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suspicious-package: init at 4.6
Date: Wed, 10 Sep 2025 13:36:46 +0000
Message-ID: <371292.rc2336795732@nixpkgs.nixlore.dev>
In-Reply-To: <371292.rc2336788696@nixpkgs.nixlore.dev>
References: <371292@nixpkgs.nixlore.dev> <371292.rc2336788696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371292#discussion_r2336795732
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suspicious-package/package.nix b/pkgs/by-name/su/suspicious-package/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications/Suspicious Package.app" $out/bin
> +    cp -R . "$out/Applications/Suspicious Package.app"
> +    ln -s "../Applications/Suspicious Package.app/Contents/SharedSupport/spkg" $out/bin
> +
> +    runHook postInstall
> +  '';

Will nix-update-script handle the archive.org updates? Looking at https://github.com/Mic92/nix-update/ I don't see it says anywhere it can handle it
