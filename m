From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-pass: init at 23.1.2
Date: Sat, 25 Nov 2023 16:13:00 +0000
Message-ID: <269769.rc1405158897@nixpkgs.nixlore.dev>
In-Reply-To: <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
References: <269769@nixpkgs.nixlore.dev> <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269769#discussion_r1405158897
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/wofi-pass.nix b/pkgs/tools/security/pass/wofi-pass.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  wrapperPath = lib.makeBinPath [
> +    coreutils
> +    findutils
> +    gnugrep
> +    libnotify
> +    (pass-wayland.withExtensions (ext: [ ext.pass-otp ]))

How does that compose if I pass a pass-wayland with existing extensions? It seems like that you should not impose extensions here or you should add a parameters for extensions.
