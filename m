From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: unbreak
Date: Wed, 22 Nov 2023 22:32:46 +0000
Message-ID: <269211.c1823588200@nixpkgs.nixlore.dev>
In-Reply-To: <269211@nixpkgs.nixlore.dev>
References: <269211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269211#issuecomment-1823588200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping will be almost certainly needed if the script uses any typelibs or settings schemas not used by GNOME Shell. If only glib typelibs are used, those should be available in gjs even without any extra environment variables. If the spawned process does not inherit environment variables from GNOME Shell, wrapper will be needed for any settings schemas.

But since it looks like the upstream patch was introduced because of NixOS in the first place, we might want to revert it upstream.
