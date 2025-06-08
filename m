From: "jasanfarah" <jasanfarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamal-proxy: init at 0.9.1
Date: Sun, 08 Jun 2025 21:47:21 +0000
Message-ID: <415043.rc2134834760@nixpkgs.nixlore.dev>
In-Reply-To: <415043.patch.768e7f8d1683@nixpkgs.nixlore.dev>
References: <415043@nixpkgs.nixlore.dev> <415043.patch.768e7f8d1683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415043#discussion_r2134834760
X-GitHub-Login: jasanfarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  doCheck = false;

I initially assumed that the internal tests would cause issues during the check phase, since most of them involve networking.

But after running it now without doCheck = false, I see that only the subpackage that gets tested. 
The subpackage doesn't have test files, so no internal networking tests will run during the check phase.

I really appreciate your feedback 🙏
