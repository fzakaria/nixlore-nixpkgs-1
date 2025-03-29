From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.plugins.addPlugins
Date: Sat, 29 Mar 2025 10:54:26 +0000
Message-ID: <394070.c2763293431@nixpkgs.nixlore.dev>
In-Reply-To: <394070@nixpkgs.nixlore.dev>
References: <394070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394070#issuecomment-2763293431
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya 
It seems this happened because some PR was not backported, but I'm not sure how there was no conflict in the plugins file.
In any case, this has lead to on `nixos-24.11` the plugin list having `243.24978.46` for `idea-ultimate` and `idea-community`, which is newer than the version of those that is actually present on `nixos-24.11` (`243.25659.59`). I'm having trouble to pin-point what PR is actually missing to be backported.

In any case, do you know what the proper way to resolve this would be, without causing any more problems?
It might be worthwhile to change the update script so it keeps the last X builds for a product as sort of a failsafe in case this happens again, I'll think about something.
