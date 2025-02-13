From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfproviderdocs: init at 0.12.1
Date: Thu, 13 Feb 2025 14:01:24 +0000
Message-ID: <366576.rc1954556553@nixpkgs.nixlore.dev>
In-Reply-To: <366576.rc1946871742@nixpkgs.nixlore.dev>
References: <366576@nixpkgs.nixlore.dev> <366576.rc1946871742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366576#discussion_r1954556553
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfproviderdocs/package.nix b/pkgs/by-name/tf/tfproviderdocs/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-X github.com/bflad/tfproviderdocs/version.Version=${version}"
> +    "-X github.com/bflad/tfproviderdocs/version.VersionPrerelease="
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/tfproviderdocs version | grep "v${version}" > /dev/null
> +  '';

I didn't know about that, thank you for the suggestion! :100:  I changed the package.nix to use that hook instead :+1:
