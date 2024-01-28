From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alvr: init at 20.6.1
Date: Sun, 28 Jan 2024 00:45:50 +0000
Message-ID: <284154.rc1468701973@nixpkgs.nixlore.dev>
In-Reply-To: <284154.rc1468688529@nixpkgs.nixlore.dev>
References: <284154@nixpkgs.nixlore.dev> <284154.rc1468688529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284154#discussion_r1468701973
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}
> +
> +    install -Dm444 ${appimageContents}/alvr.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/alvr.desktop \
> +      --replace 'Exec=alvr_dashboard' 'Exec=${pname}'

Seems reasonable, updated
