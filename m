From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 18:09:23 +0000
Message-ID: <385143.rc1972107322@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970872668@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970872668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972107322
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -1,12 +1,81 @@
> [...]
> +
> +    ${lib.concatMapStrings (file: ''
> +      if [ "$build_succeeded" != "true" ]; then
> +        mv ${file}.old ${file}
> +      else
> +        rm -f ${file}.old
> +      fi
> +    '') (map desyncFile (lib.attrNames cfg.desync))}

That's an interesting idea! I didn't like the repetition either, but this seems like it should work :smile:
