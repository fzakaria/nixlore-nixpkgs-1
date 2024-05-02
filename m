From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Thu, 02 May 2024 12:29:08 +0000
Message-ID: <306981.rc1587552623@nixpkgs.nixlore.dev>
In-Reply-To: <306981.patch.e829e10293e7@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.patch.e829e10293e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1587552623
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    # This is the original dependency:
> +    # { cases = ["8.17" "1.18.0"]; out = "0.1.0"; }
> +    # But it is not loadable. The math-comp nixpkgs configuration
> +    # will always only output version 1.18.0 for Coq 8.17.
> +    # Hence, the Coq 8.17 and math-comp 1.17.0 must be explicitly set
> +    # to load it.
> +    # (This version is not on the math-comp CI and hence not checked.)
> +    { cases = ["8.17" "1.17.0"]; out = "0.1.0"; }

Why do you want to add version `0.1.0`?
