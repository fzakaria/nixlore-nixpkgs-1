From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] icu: use upstream icu (again) on Darwin
Date: Wed, 19 Feb 2025 13:36:16 +0000
Message-ID: <383155.c2668678855@nixpkgs.nixlore.dev>
In-Reply-To: <383155@nixpkgs.nixlore.dev>
References: <383155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383155#issuecomment-2668678855
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was the discussion outside of GH. I.e. matrix?

It was discussed recently in [#macos:nixos.org](https://matrix.to/#/#macos:nixos.org). @emilazy can correct me if I missed anything, but the gist of it (IIRC):

* Packages may start to expect ICU 76 while Darwin is still on its fork of ICU 74, which could cause issues;
* Packages may expect upstream ICU and have issues with Darwin’s fork (e.g., pyicu); and
* Enabling the Bun workaround with a default ICU change is brittle. While it works now, if Node needed to pin an ICU version, it would break again.
