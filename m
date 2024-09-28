From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Sat, 28 Sep 2024 21:04:31 +0000
Message-ID: <345121.c2380894600@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2380894600
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the settings is a bit overkill and using an RFC42-style `settings` option is the right call here.

You mentioned that only these two options are the odd ones out. The most sensible thing to do here IMV is to either create high-level options for those two which internally set `settings....` or add a submodule option to the settings attr. The latter would require a way to filter inactive attributes however as it's not possible to unset submodule option attrs.
