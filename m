From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-instrumentation: fix shellcheck findings with enableStrictShellChecks enabled
Date: Sun, 12 Jan 2025 13:45:13 +0000
Message-ID: <349579.rc1912455141@nixpkgs.nixlore.dev>
In-Reply-To: <349579.patch.5c30f8caf44f@nixpkgs.nixlore.dev>
References: <349579@nixpkgs.nixlore.dev> <349579.patch.5c30f8caf44f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349579#discussion_r1912455141
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -19,8 +19,19 @@ let
>          export HOME=/root
>          export DISPLAY=:0.0
>  
> +        # Determine if this script is ran with nounset
> +        STRICT="false"

Nit: Non-exported variables are by convention lowercase in Bash scripts.
