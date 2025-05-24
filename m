From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 24 May 2025 20:35:46 +0000
Message-ID: <385143.rc2105923100@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2027502045@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2027502045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2105923100
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +253,251 @@ in
> [...]
> +          `maxDesyncAge` set to `14` (the default), then your packages will always be on
> +          a version of `nixpkgs` that is at most two weeks old.
> +          If no such version has a passing build for one week, then the `mixos-rebuild`
> +          service will still fail.
> +
> +          Finally, note that overlays are not taken into account inside desyncs. This is
> +          because, otherwise, evaluation would enter infinite loops.
> +          If you need to overlay your desyncs, you can use the `desync.*.overlays` option.

> Oh, I see. You're using the nixpkgs.overlays to implement your desynced packages.

I'm not myself, in the desync module, using overlays. However, I want to allow users to use desyncs to set packages in their local overlays, should they want to. If I did take into account overlays in desyncs, this would lead to infinite recursion.

So, unfortunately, I don't think that your idea would work?
