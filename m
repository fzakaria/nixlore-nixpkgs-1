From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] shared-mime-info: 2.3 -> 2.4
Date: Fri, 05 Jan 2024 20:27:21 +0000
Message-ID: <278999.c1879220646@nixpkgs.nixlore.dev>
In-Reply-To: <278999@nixpkgs.nixlore.dev>
References: <278999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278999#issuecomment-1879220646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [crash](https://github.com/NixOS/nixpkgs/issues/271991) is actually caused by both 2.3 and 2.4 being on `XDG_DATA_DIRS` simultaneously, see https://bugs.archlinux.org/task/80279. The proper fix would be backporting [glib 2.78.3](https://github.com/NixOS/nixpkgs/pull/273161).
