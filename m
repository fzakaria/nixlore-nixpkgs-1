From: "fridtjof" <fridtjof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss: update feed-icons handling
Date: Sun, 03 Aug 2025 23:15:23 +0000
Message-ID: <371761.c3148765393@nixpkgs.nixlore.dev>
In-Reply-To: <371761@nixpkgs.nixlore.dev>
References: <371761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371761#issuecomment-3148765393
X-GitHub-Login: fridtjof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh okay, I figured it out.

As of the current version of tt-rss used (0-unstable-2025-04-17), TTRSS_ICONS_DIR is still used, but exclusively for migrating old feed icons to the new directory.

As of May 22nd, this migration code is no longer there: https://gitlab.tt-rss.org/tt-rss/tt-rss/-/commit/25d86552149830235a7f3908fa17fdb9d0b0dc5f

I'll re-add the tmpfiles entry and add a comment as to why it's left in there.
However, I'm not familiar with how migrations like this are handled in relation to NixOS's release schedule, backporting practices and upgrade support.

Would this break for NixOS users if tt-rss was bumped up beyond May 22nd inbetween releases?
