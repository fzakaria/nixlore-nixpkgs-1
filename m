From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_switch-to-configuration-ng:_update_rust-ini_to_?= =?utf-8?q?support_multi-line_INI=E2=80=A6?=
Date: Sat, 21 Sep 2024 02:44:33 +0000
Message-ID: <343145.rc1769457429@nixpkgs.nixlore.dev>
In-Reply-To: <343145.rc1767795113@nixpkgs.nixlore.dev>
References: <343145@nixpkgs.nixlore.dev> <343145.rc1767795113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343145#discussion_r1769457429
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml
> @@ -12,7 +12,9 @@ glob = "0.3.1"
>  log = "0.4.21"
>  nix = { version = "0.28.0", features = ["fs", "signal"] }
>  regex = "1.10.4"
> -rust-ini = "0.21.0"
> +rust-ini = { git = "https://github.com/jmbaur/rust-ini", branch = "multi-line", features = [
> +  "inline-comment",
> +] }

So I have a PR for upstream [here](https://github.com/zonyitoo/rust-ini/pull/137). @emilazy Assuming I have changes to make to that PR to be acceptable for merging upstream, do you think it would be best to pin to a different branch here with the same changes? I think github keeps unreachable git objects on their end, but might be best to not take that chance.
