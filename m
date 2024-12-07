From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Sat, 07 Dec 2024 18:02:41 +0000
Message-ID: <352629.c2525263157@nixpkgs.nixlore.dev>
In-Reply-To: <352629@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#issuecomment-2525263157
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite follow, how would nixpkgs know which of the two systems (build or host) the config options apply to?

Hmm, yeah — maybe they should be properties of the platform that you can pass in when you instantiate Nixpkgs, like some of the other attributes here, and have a name that suggests it's a policy decision rather than a platform fact, like "enableLocalization" instead of "hasLocalization"?

> Also tbh. most of these options are determined by the libc, which is part of the platform. (E.g. you want `hasFilesystem = true` iff your libc has some implementation for `fopen`, etc.)

That makes sense, although here you're not checking libc.  Maybe that would be better?
