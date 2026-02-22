From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 22 Feb 2026 21:03:04 +0000
Message-ID: <376299.rc2838504932@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2754501190@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2754501190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2838504932
X-GitHub-Login: RossSmyth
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

Please actually think about this review instead of saying that is is complicated. It is making it more future-proof.
