From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Drop kbrequest.target symlink
Date: Tue, 12 Aug 2025 18:43:07 +0000
Message-ID: <419015.rc2270809917@nixpkgs.nixlore.dev>
In-Reply-To: <419015.rc2270544792@nixpkgs.nixlore.dev>
References: <419015@nixpkgs.nixlore.dev> <419015.rc2270544792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419015#discussion_r2270809917
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -524,7 +524,9 @@ rec {
>            # Stupid misc. symlinks.
>            ln -s ${cfg.defaultUnit} $out/default.target
>            ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target

For clarity, I think we should Nixify these defaults but I think it’s not really in scope for this PR – I just think that if we’re not setting up `kbrequest.target` by default we shouldn’t set it at all here, in favour of our normal systemd configuration mechanisms.
