From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.nixosTest: Deprecate
Date: Mon, 22 Apr 2024 17:18:51 +0000
Message-ID: <293891.rc1575111793@nixpkgs.nixlore.dev>
In-Reply-To: <293891.rc1516358652@nixpkgs.nixlore.dev>
References: <293891@nixpkgs.nixlore.dev> <293891.rc1516358652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293891#discussion_r1575111793
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -118,6 +118,7 @@
>         * make sense for this evaluation of Nixpkgs.
>         */
>        nixosTesting =
> +        lib.warn "testers.nixosTest is deprecated. Use testers.runNixOSTest instead."

Never mind, looks like that doesn't work either..

Thinking about this again, I believe we need to not expose the attribute at all if `config.allowAliases = false` (which then also prevents uses in Nixpkgs).
