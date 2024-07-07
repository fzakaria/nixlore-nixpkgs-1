From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goatcounter: init at 2.5.0
Date: Sun, 07 Jul 2024 21:23:48 +0000
Message-ID: <325118.rc1667767287@nixpkgs.nixlore.dev>
In-Reply-To: <325118.patch.8c56982378b3@nixpkgs.nixlore.dev>
References: <325118@nixpkgs.nixlore.dev> <325118.patch.8c56982378b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325118#discussion_r1667767287
X-GitHub-Login: pbsds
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

```suggestion
    inherit version;
```

the r-ryantm bot is prone to change `rev` to `refs/tags/v${version}`
