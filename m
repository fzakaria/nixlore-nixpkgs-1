From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-sessionizer: 0.4.0-unstable-2024-02-06 -> 0.4.2
Date: Mon, 25 Mar 2024 14:56:28 +0000
Message-ID: <298913.rc1537731837@nixpkgs.nixlore.dev>
In-Reply-To: <298913.rc1537653776@nixpkgs.nixlore.dev>
References: <298913@nixpkgs.nixlore.dev> <298913.rc1537653776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298913#discussion_r1537731837
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -7,28 +7,29 @@
> [...]
> -}: let
> +}:
> +let
>  
>    name = "tmux-sessionizer";
> -  # v0.4.1 is not released yet, but v0.4.0 has version discrepancy between Cargo.toml and Cargo.lock and does not build
> -  version = "0.4.0-unstable-2024-02-06";
> +  version = "v0.4.2";

Ah! That's weird. I just forced pushed some changes, and when I do the following, both build fine:
```
nix-build -A tmux-sessionizer
nix-build -A tmux-sessionizer.passthru.tests
```
Also, it seems like [Cargo.lock](https://github.com/jrmoulton/tmux-sessionizer/blob/v0.4.2/Cargo.lock#L915) and [Cargo.toml](https://github.com/jrmoulton/tmux-sessionizer/blob/v0.4.2/Cargo.toml#L3) *are* in sync if I go to the commit associated with the release. Maybe the tag was moved to a different commit?
