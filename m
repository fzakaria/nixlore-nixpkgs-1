From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edcas-client: init at 0.2.6
Date: Sat, 13 Jan 2024 00:40:20 +0000
Message-ID: <280601.rc1451055459@nixpkgs.nixlore.dev>
In-Reply-To: <280601.patch.1eb69c32348f@nixpkgs.nixlore.dev>
References: <280601@nixpkgs.nixlore.dev> <280601.patch.1eb69c32348f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280601#discussion_r1451055459
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edcas-client/package.nix b/pkgs/by-name/ed/edcas-client/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace ./src/app/materials.rs --replace '/usr/share/edcas-client/' "$out/usr/share/"
> +    substituteInPlace ./src/app/settings.rs --replace '/etc/edcas-client/' "$out/etc/"
> +    substituteInPlace ./src/app/about.rs --replace '/usr/share/edcas-client/' "$out/"
> +    substituteInPlace ./src/app/news.rs --replace '/usr/share/edcas-client/' "$out/"
> +    substituteInPlace ./src/main.rs --replace '/usr/share/edcas-client/' "$out/"

Typo?
```suggestion
    substituteInPlace ./src/app/about.rs --replace '/usr/share/edcas-client/' "$out/share/"
    substituteInPlace ./src/app/news.rs --replace '/usr/share/edcas-client/' "$out/share/"
    substituteInPlace ./src/main.rs --replace '/usr/share/edcas-client/' "$out/share/"
```
