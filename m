From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goatcounter: init at 2.5.0
Date: Sun, 07 Jul 2024 22:44:40 +0000
Message-ID: <325118.rc1667779679@nixpkgs.nixlore.dev>
In-Reply-To: <325118.rc1667767287@nixpkgs.nixlore.dev>
References: <325118@nixpkgs.nixlore.dev> <325118.rc1667767287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325118#discussion_r1667779679
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goatcounter/package.nix b/pkgs/by-name/go/goatcounter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "-w"
> +    "-X zgo.at/goatcounter/v2.Version=${src.rev}"
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = goatcounter;
> +    command = "goatcounter version";
> +    version = src.rev;

For some(?) reason the test failed with `inherit version` so 8c56982378b3e5639abb8639c0a7271474cc052d uses `version` but interpolated which built successfully.
