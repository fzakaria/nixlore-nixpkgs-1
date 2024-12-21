From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sat, 21 Dec 2024 16:03:20 +0000
Message-ID: <323382.rc1894650908@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1894650908
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    ]
> +  );
> +
> +  qtWrapperArgs = lib.optionals archiveSupport [ ''--prefix PATH : ${lib.makeBinPath [ p7zip ]}'' ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/kcc-c2e --prefix PATH : ${lib.makeBinPath [ p7zip ]}
> +  '';

Should only use qtWrapperArgs *or* wrapProgram, I guess.
```
/nix/store/4j2h2897qwlk411izbsbqwh4qjcgra01-kcc-7.0.0/bin/
├── kcc
├── kcc-c2e
├── .kcc-c2e-wrapped
├── .kcc-c2e-wrapped_
├── ..kcc-c2e-wrapped-wrapped
├── kcc-c2p
├── .kcc-c2p-wrapped
├── ..kcc-c2p-wrapped-wrapped
├── .kcc-wrapped
└── ..kcc-wrapped-wrapped
```
