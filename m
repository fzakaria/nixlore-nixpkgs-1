From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Sun, 30 Nov 2025 07:10:26 +0000
Message-ID: <419046.c3592297611@nixpkgs.nixlore.dev>
In-Reply-To: <419046@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046#issuecomment-3592297611
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `edid-decode` and aliasing has caused a bit of breakage here. Previously that package was available for all, but is now `platforms.linux` only.

That precludes usage on Darwin (where I've just hit this) and looks like it may impact `hw-probe` and `edid-generator`, which both have wider platform scopes.

Although it's now in that same repo, IMO there could be some value in keeping a discrete package available.
