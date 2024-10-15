From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taterclient-ddnet: init at 8.6.0
Date: Tue, 15 Oct 2024 07:21:25 +0000
Message-ID: <346206.rc1800594668@nixpkgs.nixlore.dev>
In-Reply-To: <346206.patch.d455bca0cd83@nixpkgs.nixlore.dev>
References: <346206@nixpkgs.nixlore.dev> <346206.patch.d455bca0cd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346206#discussion_r1800594668
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    "-DTOOLS=OFF"
> +    "-DCLIENT_EXECUTABLE=${clientExecutable}"
> +  ];
> +
> +  # Tests loop forever on Darwin for some reason
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +  checkTarget = "run_tests";
> +

```suggestion

  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
    # Upstream links against <prefix>/lib while it installs this library in <prefix>/lib/ddnet
    install_name_tool -change "$out/lib/libsteam_api.dylib" "$out/lib/ddnet/libsteam_api.dylib" "$out/bin/${clientExecutable}"
  '';

```
