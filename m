From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Wed, 12 Mar 2025 02:11:31 +0000
Message-ID: <286672.c2716210170@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2716210170
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked meanwhile how Grub does it, and actually it creates a default "NixOS" option along with a "NixOS - All generations" directory containing a list of all generations.
So since the "NixOS" entry is always a link to the latest one there is no problem with new entries.

The problem if we don't do that for systemd-boot is that every time a new generation will be created, the user will have to select it manually afterwards, which is super annoying.

I suggest that it is at least clearly documented.
