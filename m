From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: fix version string
Date: Sun, 16 Jun 2024 18:53:26 +0000
Message-ID: <320219.rc1641953991@nixpkgs.nixlore.dev>
In-Reply-To: <320219.patch.7af35f2cc492@nixpkgs.nixlore.dev>
References: <320219@nixpkgs.nixlore.dev> <320219.patch.7af35f2cc492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320219#discussion_r1641953991
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyreqwest-impersonate/default.nix b/pkgs/development/python-modules/pyreqwest-impersonate/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  buildInputs = [ rustPlatform.bindgenHook ];
> +
> +  env.BORING_BSSL_PATH = "${boringssl-wrapper}";
> +
> +  passthru.optional-dependencies = {
> +    dev = [ pytest ];
> +  };
> +


It might be helpful to explicitly state that we're not running checks by adding `doCheck = false;` And the reason for it could be written above it in a comment (e.g. "tests use network")
