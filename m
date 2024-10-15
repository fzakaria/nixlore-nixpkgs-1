From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taterclient-ddnet: init at 8.6.0
Date: Tue, 15 Oct 2024 16:27:19 +0000
Message-ID: <346206.rc1801539942@nixpkgs.nixlore.dev>
In-Reply-To: <346206.rc1800594668@nixpkgs.nixlore.dev>
References: <346206@nixpkgs.nixlore.dev> <346206.rc1800594668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346206#discussion_r1801539942
X-GitHub-Login: theobori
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

I applied this changed to `taterclient-ddnet` and `ddnet`.
