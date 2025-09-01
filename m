From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Mon, 01 Sep 2025 13:59:12 +0000
Message-ID: <306767.rc2314043015@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc2313860138@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc2313860138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2314043015
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  version = "0-unstable-2025-08-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "fgsfdsfgs";
> +    repo = "perfect_dark";
> +    rev = "bb4fcffeb5dc382fce4c609897a2e82590d7d709";
> +    hash = "sha256-XLmAjwEzz4fPpHuk3IBmhhDfiuudwMTnYgVe6Wcfdsg=";
> +  };

Ah, I see.

I feel like that would still be better served as a hook so we don't need to vendor that code across packages. We're just replacing one small `postPatch` instruction with a more complex set of instructions in `postFetch` + a patch file in-tree. Without more abstractions, that feels like a downgrade.
