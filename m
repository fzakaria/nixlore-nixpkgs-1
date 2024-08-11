From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 11 Aug 2024 11:59:29 +0000
Message-ID: <329721.rc1712971586@nixpkgs.nixlore.dev>
In-Reply-To: <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1712971586
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/apple-oss-distributions/xar";
> +    description = "An easily extensible archive format";
> +    license = lib.licenses.bsd3;
> +    maintainers = lib.attrValues { inherit (lib.maintainers) copumpkin tie; };

In the Darwin refactor, I’ve been changing source release maintainers to `lib.teams.darwin.members` because the existing maintainers on them are inactive. Using the Darwin team prevents that (assuming the members of that team are not themselves inactive, but that’s easily fixable).
