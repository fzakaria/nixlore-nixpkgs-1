From: "mlh-csis" <mlh-csis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m1-terraform-provider-helper: init at 0.9.0
Date: Fri, 13 Dec 2024 09:21:47 +0000
Message-ID: <364608.rc1883617331@nixpkgs.nixlore.dev>
In-Reply-To: <364608.rc1883605959@nixpkgs.nixlore.dev>
References: <364608@nixpkgs.nixlore.dev> <364608.rc1883605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364608#discussion_r1883617331
X-GitHub-Login: mlh-csis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1-terraform-provider-helper/package.nix b/pkgs/by-name/m1/m1-terraform-provider-helper/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp dist/release/m1-terraform-provider-helper $out/bin/
> +  '';
> +
> +  # testtarget in makefile relies on git
> +  doCheck = false;

No, the git command will still fail since `fetchFromGithub` leaves a dir, not a local repo. I will look into replacing the test target from the Makefile.
