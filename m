From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 08:03:10 +0000
Message-ID: <385143.rc2106120562@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2027503111@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2027503111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106120562
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +253,251 @@ in
> [...]
> +
> +          If it is used, then the `nixos-upgrade-desyncs` command is added to the system
> +          environment, that can be used to try to upgrade the desyncs to the current channel
> +          version.
> +          If they build fine then they will be upgraded, if not they will be left at their
> +          current setting.
> +
> +          Using `maxDesyncAge`, you can limit the number of rebuilds that one nixpkgs

Oh yes now that you say it that does ring a bell, thank you! I'm surprised that there aren't more options making use of that, if there were enough examples to copy-paste from it'd make things much easier… well at least after this PR the auto-upgrade module will be such an example!
