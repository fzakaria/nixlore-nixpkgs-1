From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 20:30:17 +0000
Message-ID: <302688.rc1563165964@nixpkgs.nixlore.dev>
In-Reply-To: <302688.rc1562172167@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.rc1562172167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1563165964
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11519,12 +11519,21 @@ with pkgs;
>      etcDir = "/etc/ssh";
>    };
>  
> +  opensshWithKerberos = openssh.override {

Maybe but that's basically the case for all existing variants so the situation is not really worse with this contribution. Having a meaningful integration test could be interesting but it should probably be written and maintained by someone having an actual Kerberos/GSSAPI setup.
