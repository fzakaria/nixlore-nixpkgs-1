From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Tue, 02 Dec 2025 15:55:08 +0000
Message-ID: <419046.c3602746489@nixpkgs.nixlore.dev>
In-Reply-To: <419046@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046#issuecomment-3602746489
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just had a quick play with adding some optionality to those dependencies. Unfortunately the build is now blocking by [needing to link to `librt`](https://git.linuxtv.org/v4l-utils.git/tree/meson.build#n127), which does not exist on Darwin.

I'm not super familiar with Meson so this is a good excuse to change that. I'll keep working at something here then hopefully send a PR your way.
