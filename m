From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] postgresqlPackages: enable update scripts and update many packages
Date: Tue, 19 Nov 2024 15:04:10 +0000
Message-ID: <356283.rc1848532740@nixpkgs.nixlore.dev>
In-Reply-To: <356283.patch.68254e438c9a@nixpkgs.nixlore.dev>
References: <356283@nixpkgs.nixlore.dev> <356283.patch.68254e438c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356283#discussion_r1848532740
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix
> @@ -60,70 +60,88 @@
> [...]
> -        # We'll now remove the /nix/store/<postgresql> part:
> -        if [[ -d "$out${postgresql}" ]]; then
> -            cp -alt "$out" "$out${postgresql}"/*
> -            rm -r "$out${postgresql}"
> -        fi
> +      installFlags = [
> +        "DESTDIR=${placeholder "out"}"
> +      ] ++ prevAttrs.installFlags or [ ];

@NixOS/nix-formatting so I don't know about the current state, but after reading this diff, I'm about to get a bad feeling about our formatting efforts: the file was formatted before already, but now has another indent which makes it very hard to distinguish between indents from the formatter and actual changes.

To quote from RFC166:

> We want a unified Nix code style that's consistent with itself, easily readable, accessible and __results in readable diffs.__

(emphasis mine)

I don't think this is given at all here.

I know very well that the entire topic is pretty complex and I appreciate your efforts. I'm sorry for being rather direct here, but seeing this diff and having to expect more of those in the future makes me uncomfortable.
