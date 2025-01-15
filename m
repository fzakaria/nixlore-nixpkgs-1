From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.2.3 -> 4.8.3.1
Date: Wed, 15 Jan 2025 21:15:32 +0000
Message-ID: <374131.rc1917343868@nixpkgs.nixlore.dev>
In-Reply-To: <374131.patch.ae02b6eae86f@nixpkgs.nixlore.dev>
References: <374131@nixpkgs.nixlore.dev> <374131.patch.ae02b6eae86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374131#discussion_r1917343868
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -20,8 +20,20 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "amnezia-vpn";
> +    repo = "amnezia-client";
> +    tag = version;
> +    hash = "sha256-U/fVO9GcSdxFg5r57vX5Ylgu6CMjG4GKyInIgBNUiEw=";
> +    fetchSubmodules = true;
> +  };

Is there a specific reason to be dropping this over continuing to use `finalAttrs`? The latter allows for much easier time in overriding, and from a quick look it doesn't seem these are used anywhere except in the main derivation
