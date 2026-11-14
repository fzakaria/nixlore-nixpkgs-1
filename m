From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Sat, 14 Nov 2026 22:58:06 +0000
Message-ID: <348238.c6885538164@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#issuecomment-6885538164
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A conceptual difficulty I've just run into is that adding an attribute for memoisation causes false negatives platformMatch because it's just a dumb matchAttrs.

But tbh. we have a custom data format here anyway, so we can just make it `{ constraint = <raw value>; memoised = <bool>; }` all the way through.
