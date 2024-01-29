From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Mon, 29 Jan 2024 18:07:49 +0000
Message-ID: <268559.rc1470001253@nixpkgs.nixlore.dev>
In-Reply-To: <268559.rc1469896727@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.rc1469896727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1470001253
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-rs/default.nix b/pkgs/os-specific/linux/tuxedo-rs/default.nix
> @@ -1,29 +1,43 @@
> [...]
>    # NOTE: This src is shared with tailor-gui.
>    # When updating, the tailor-gui.cargoDeps hash needs to be updated.
>    src = fetchFromGitHub {
> -    owner = "AaronErhardt";
> -    repo = "tuxedo-rs";
> -    rev = "74b863e6dcb1ec2e6c8fb02c16bb6f23b59e67f6";
> -    hash = "sha256-Yujki2vGzaT8Ze5Usk8FPg8bn86MvyyPTiWuWwEw7Xs=";
> +    inherit owner;

Sadly, I don't have a guideline for this but I think I can explain why this is needed: If you call `overrideAttrs` on such a derivation trying to change `pname`, the fetcher would not be able to retrieve the sources anymore. However, sometimes you want to change the `pname` without changing the sources. For example, we do this for systemdMinimal.
