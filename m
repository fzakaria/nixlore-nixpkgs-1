From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:39:26 +0000
Message-ID: <346043.rc1786943933@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.4624bd7959a6@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.4624bd7959a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786943933
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  libplatform = fetchFromGitHub {
> +    owner = "apple-oss-distributions";
> +    repo = "libplatform";
> +    rev = "libplatform-316.100.10";
> +    hash = "sha256-gojt3sWOr7XO2yYI/B1CmNLTPFieSfoNtlOgQahOCok=";
> +  };
> +
> +  # Use the same vendored version of xnu as system_cmds, so it only has to download once.

It’s not an invariant. It’s just a reason for a lazy copy/paste. Once we’re on a newer SDK by default, it will probably be fine to use `apple-sdk.sourceRelease "xnu"`.
