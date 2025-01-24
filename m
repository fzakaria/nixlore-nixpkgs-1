From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at 0-unstable-2025-01-06
Date: Fri, 24 Jan 2025 13:35:37 +0000
Message-ID: <371817.rc1928688050@nixpkgs.nixlore.dev>
In-Reply-To: <371817.patch.e0d82c699c07@nixpkgs.nixlore.dev>
References: <371817@nixpkgs.nixlore.dev> <371817.patch.e0d82c699c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371817#discussion_r1928688050
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/vst/airwindows
> +
> +    find "$PWD" -type f -name "*.so" -exec install -Dm755 {} $out/lib/vst/airwindows \;
> +  '';
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

you could also use `unstableGitUpdater`, if you prefer a terser version
