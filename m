From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: mark broken
Date: Mon, 28 Oct 2024 10:23:45 +0000
Message-ID: <351120.rc1818789068@nixpkgs.nixlore.dev>
In-Reply-To: <351120.patch.2806062dd65b@nixpkgs.nixlore.dev>
References: <351120@nixpkgs.nixlore.dev> <351120.patch.2806062dd65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351120#discussion_r1818789068
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
> @@ -120,6 +120,7 @@ in buildGoModule rec {
>      license     = licenses.bsd3;
>      maintainers = with maintainers; [ thoughtpolice domenkozar ];
>      # never built on aarch64-darwin since first introduction in nixpkgs
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
> +    # broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
> +    broken = true;

How about adding a bit more context for folks unfamiliar with the details?
```suggestion
    # broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
    # Upstream does not support Go > 1.21; for update refer to https://github.com/NixOS/nixpkgs/issues/351119
    broken = true;
```
