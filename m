From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Sat, 28 Jun 2025 20:40:47 +0000
Message-ID: <420675.rc2173519928@nixpkgs.nixlore.dev>
In-Reply-To: <420675.patch.4e681f2a04ae@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev> <420675.patch.4e681f2a04ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#discussion_r2173519928
X-GitHub-Login: aidalgol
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

The `let ... in` here seems redundant, since it's the only expression in the function.  Am I missing something?

Also, I think it would be worth putting a brief comment explaining the purpose of mapping this function across the plugins attrset.
