From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paup: Rename paup to paup-cli
Date: Fri, 01 Nov 2024 09:15:16 +0000
Message-ID: <341265.rc1825616988@nixpkgs.nixlore.dev>
In-Reply-To: <341265.rc1824988838@nixpkgs.nixlore.dev>
References: <341265@nixpkgs.nixlore.dev> <341265.rc1824988838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341265#discussion_r1825616988
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1175,6 +1175,7 @@ mapAliases ({
>    partition-manager = libsForQt5.partitionmanager; # Added 2024-01-08
>    pash = throw "'pash' has been removed: abandoned by upstream. Use 'powershell' instead"; # Added 2023-09-16
>    patchelfStable = patchelf; # Added 2024-01-25
> +  paup = lib.warn "'paup' has been renamed to 'paup-cli'" paup-cli; # Added 2024-09-11

I personally don't see too much value in raising a warning, as it would be fine for users to use the alias until it gets removed at some point. We don't really have stability guarantees on unstable, and people upgrading between stable revisions are expected to read the release notes and deal with errors in their configurations.

I think it would be interesting to offer some sort of `warnAliases` option in nixpkgs, that would raise a warning every time an alias is used. But that would be out of scope for this PR
