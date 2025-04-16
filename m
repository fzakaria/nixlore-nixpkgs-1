From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] font-{alias,util}, gccmakedep, libp{ciacces,threadstub}s: refactor and migrate to pkgs/by-name from xorg namespace
Date: Wed, 16 Apr 2025 15:57:15 +0000
Message-ID: <369520.rc2047244305@nixpkgs.nixlore.dev>
In-Reply-To: <369520.rc2039033264@nixpkgs.nixlore.dev>
References: <369520@nixpkgs.nixlore.dev> <369520.rc2039033264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369520#discussion_r2047244305
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpciaccess/package.nix b/pkgs/by-name/li/libpciaccess/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hash = "sha256-SvQ0RLOK21VF0O0cLORtlgjMR7McI4f8UYFlZ2Wm+nY=";
> +  };
> +
> +  # not sure if needed
> +  hardeningDisable = [
> +    "bindnow"
> +    "relro"
> +  ];

@thefloweringash viewing the git blame of `generate-expr-from-tarballs.pl`, i see that `hardeningDisable = ["bindnow" "relrow"];` comes from you through https://github.com/NixOS/nixpkgs/commit/9454f71fefcbe413fdfcb61b510256f1301c5f5c (#45328)

What has hardening to do with overrideScope'?
Why was it added to every xorg package?
Can it safely be removed?
