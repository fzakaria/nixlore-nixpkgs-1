From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chip-ota-provider-app: init at 2024.7.2
Date: Thu, 30 Jan 2025 13:37:12 +0000
Message-ID: <377902.rc1935626012@nixpkgs.nixlore.dev>
In-Reply-To: <377902.rc1935625580@nixpkgs.nixlore.dev>
References: <377902@nixpkgs.nixlore.dev> <377902.rc1935625580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377902#discussion_r1935626012
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chip-ota-provider-app/package.nix b/pkgs/by-name/ch/chip-ota-provider-app/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [ libnl autoPatchelfHook stdenv.cc.cc.lib ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src $out/bin/chip-ota-provider-app
> +    chmod u+wx $out/bin/chip-ota-provider-app
> +  '';

Can also probably use `install` or `installBin`
