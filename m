From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector-contrib: 0.87.0 -> 0.96.0
Date: Wed, 14 Feb 2024 13:31:45 +0000
Message-ID: <281809.rc1489468011@nixpkgs.nixlore.dev>
In-Reply-To: <281809.patch.08b58d78541a@nixpkgs.nixlore.dev>
References: <281809@nixpkgs.nixlore.dev> <281809.patch.08b58d78541a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281809#discussion_r1489468011
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
> @@ -41,16 +42,21 @@ buildGoModule rec {
> [...]
> -  checkFlags = lib.optionals stdenv.isDarwin
> -    [ "-skip" "TestDefaultExtensions/memory_ballast" ];
> +  checkFlags = [
> +    # collectd test tries and fails to bind to port 8081
> +    # mezo test tries to reach external service
> +    # memory_ballast test fails on darwin for mysterious reasons.
> +    "-skip=TestDefaultReceivers/collectd|TestDefaultExporters/mezmo${if stdenv.isDarwin then "|TestDefaultExtensions/memory_ballast" else ""}"
> +  ];

```suggestion
  checkFlags = [
    # collectd test tries and fails to bind to port 8081
    # mezmo test tries to reach external service
    "-skip=TestDefaultReceivers/collectd|TestDefaultExporters/mezmo"
  ] ++ lib.optionals stdenv.isDarwin [
    # memory_ballast test fails on darwin for mysterious reasons
    "-skip=TestDefaultExtensions/memory_ballast"
  ];
```

Different formatting to be a bit more readable and fixed a spelling issue in the comments
