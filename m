From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Sat, 28 Jun 2025 21:21:25 +0000
Message-ID: <420675.rc2173529436@nixpkgs.nixlore.dev>
In-Reply-To: <420675.rc2173519928@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev> <420675.rc2173519928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#discussion_r2173529436
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -3,28 +3,57 @@
> [...]
> +                touch $out
> +                ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
> +                ${nu} -n -c "plugin use --plugin-config $out ${plugin}"
> +              '';
> +          }
> +        );
> +      in
> +      withChecks

> The `let ... in` here seems redundant, since it's the only expression in the function. Am I missing something?

It's self-referential: When we define `passthru.tests.loadCheck`, we need the output of the package - including the other overrides or the package will build twice - in order to run the test. At first I just called `overrideAttrs` twice, but this is more concise.



> Also, I think it would be worth putting a brief comment explaining the purpose of mapping this function across the plugins attrset.

Done. Also added a comment on this topic (plugins only being compatible with the same major/minor version of nushell) in the main `nushell` package.
