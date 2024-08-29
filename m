From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Thu, 29 Aug 2024 15:12:51 +0000
Message-ID: <335277.rc1736446914@nixpkgs.nixlore.dev>
In-Reply-To: <335277.rc1720507398@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.rc1720507398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1736446914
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

Fair enough, we can have the note, but I think we should drop the “canonical” sentence or at least change it to just `xxd`, because `unixtools` is somewhere between silly and an implementation detail IMO. The in‐tree users seem to generally use `xxd`, and that seems correct to me because it makes overrides easier.
