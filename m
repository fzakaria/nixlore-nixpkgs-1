From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: fix nix-update-script version-regex and webapp auto-update
Date: Tue, 18 Jun 2024 15:35:12 +0000
Message-ID: <316812.r2125825434@nixpkgs.nixlore.dev>
In-Reply-To: <316812@nixpkgs.nixlore.dev>
References: <316812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316812#pullrequestreview-2125825434
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

good news first: I have tested this by simply running `nix-update mattermost` on the nixpkgs checkout, and your change works as expected & it does update everything to the latest version now.

bad news: this currently only works without the version regex. When doing `nix-update mattermost -u` to use the script defined via `passthru`, `nix-update` fails to find any suitable version. Afaict, this is simply because the `https://github.com/mattermost/mattermost/releases.atom` file is truncated too aggressively (so that the `v9.5.6` release has already been pushed out again by newer point releases for the `9.6` and newer release series), and is not actually a problem with our update script. But it does mean we can't test it as thoroughly as I'd like.

… actually, if upstream regularly pushes out enough point releases to crowd out that atom feed, it might also explain at least some of the cases where the `r-ryantm` bot failed to pick up on new updates?

Reviewed-by: stuebinm <stuebinm@users.noreply.github.com>
