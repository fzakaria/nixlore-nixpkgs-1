From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lprobe: init at 0.1.3
Date: Thu, 29 Aug 2024 06:56:53 +0000
Message-ID: <337174.rc1735668304@nixpkgs.nixlore.dev>
In-Reply-To: <337174.patch.3f5602bf9752@nixpkgs.nixlore.dev>
References: <337174@nixpkgs.nixlore.dev> <337174.patch.3f5602bf9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337174#discussion_r1735668304
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lp/lprobe/package.nix b/pkgs/by-name/lp/lprobe/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A command-line tool to perform Local Health Check Probes inside Container Images (ECS, Docker)";
> +    homepage = "https://github.com/fivexl/lprobe";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ cageyv ];
> +    mainProgram = "lprobe";
> +  };

```suggestion
  meta = {
    description = "A command-line tool to perform Local Health Check Probes inside Container Images (ECS, Docker)";
    homepage = "https://github.com/fivexl/lprobe";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ cageyv ];
    mainProgram = "lprobe";
  };
```
As suggested in: https://github.com/NixOS/nixpkgs/issues/208242

`platforms` is missing also, that should be added.
