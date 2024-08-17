From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 01:17:45 +0000
Message-ID: <335277.rc1720507398@nixpkgs.nixlore.dev>
In-Reply-To: <335277.patch.04cf7c0cd4fa@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.patch.04cf7c0cd4fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1720507398
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -368,6 +368,8 @@
>  
>  - The `shadowstack` hardening flag has been added, though disabled by default.
>  
> +- `xxd` is now provided by the `tinyxxd` package, rather than `vim`, to reduce closure size and vulnerability impact. The canonical way to reference it across all platforms is `unixtools.xxd`.

This is a pretty inside‐baseball change and the two should be 1:1 replacements. I don’t think we should clutter the release notes with this. (Plus, we `inherit` it from `unixtools`, so isn’t `pkgs.xxd` just as canonical?)
