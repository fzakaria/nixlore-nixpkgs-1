From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPackages.sendtokodi: requires insecure youtube-dl, breaks stable
Date: Mon, 15 Jul 2024 21:17:11 +0000
Message-ID: <326548.c2229457675@nixpkgs.nixlore.dev>
In-Reply-To: <326548@nixpkgs.nixlore.dev>
References: <326548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326548#issuecomment-2229457675
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> youtube-dl code was never even used or executed in the entire life of this package in nixpkgs anyways, so all one has to do is remove youtube-dl from [this](https://github.com/NixOS/nixpkgs/blob/a046c1202e11b62cbede5385ba64908feb7bfac4/pkgs/applications/video/kodi/addons/sendtokodi/default.nix#L31) line and everything will be fine

@aanderse This isn't entirely true, as users can toggle between the two of them via a configuration. But regardless of that I agree that patching out the dependency is the right thing to do, even if it means that we will dishonor that configuration now.

I've created https://github.com/NixOS/nixpkgs/pull/327480 to do so.
