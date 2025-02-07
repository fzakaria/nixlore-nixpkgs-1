From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfproviderdocs: init at 0.12.1
Date: Fri, 07 Feb 2025 17:04:08 +0000
Message-ID: <366576.rc1946871742@nixpkgs.nixlore.dev>
In-Reply-To: <366576.patch.513a542b4633@nixpkgs.nixlore.dev>
References: <366576@nixpkgs.nixlore.dev> <366576.patch.513a542b4633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366576#discussion_r1946871742
X-GitHub-Login: ambroisie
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

Use [`versionCheckHook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) instead.
