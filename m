From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goatcounter: init at 2.5.0
Date: Sun, 07 Jul 2024 13:43:59 +0000
Message-ID: <325118.rc1667697777@nixpkgs.nixlore.dev>
In-Reply-To: <325118.patch.8c56982378b3@nixpkgs.nixlore.dev>
References: <325118@nixpkgs.nixlore.dev> <325118.patch.8c56982378b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325118#discussion_r1667697777
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goatcounter/package.nix b/pkgs/by-name/go/goatcounter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mainProgram = "goatcounter";
> +  };
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = goatcounter;
> +    command = "goatcounter version";
> +    version = src.rev;
> +  };

not a blocker, but the majority prefers `meta` to sit a the bottom, please move `passthru` above `meta`
