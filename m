From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 02 Feb 2026 14:03:29 +0000
Message-ID: <376299.rc2754501190@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2754501190
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +                runHook postInstall
> +            '';
> +
> +          dontConfigure = args'.dontConfigure or true;
> +          dontFixup = args'.dontFixup or true;
> +
> +          inherit outputHash outputHashAlgo;

I would recommend splitting the fetching into a seperate FOD.

Keeping the FOD logic as minimal as possible to avoid caching problems. Ideally decouple from the `bun` binary, or add invalidation logic.

Lessons learned from the deno fetcher PR, which got reverted due to this concern raised.
https://github.com/NixOS/nixpkgs/pull/407434

The problem:

If anything changes in a future `bun` binary nixpkgs binary-cache caches FODs with outputHashes that people cannot reproduce locally anymore. Since they are always substituted in CI and for most people. It will likely go unnoticed.
