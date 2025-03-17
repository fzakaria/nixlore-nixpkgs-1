From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu[-primehack]: cleanup, move to by-name
Date: Mon, 17 Mar 2025 06:27:40 +0000
Message-ID: <390208.c2728315976@nixpkgs.nixlore.dev>
In-Reply-To: <390208@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208#issuecomment-2728315976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The move-to-by-name commit drops a bunch of darwin inputs, including `moltenvk` which i assume is critical.

You are right. All the other ones are now provided automatically by `stdenv`, but not `moltenvk`. I added it back.

> The title of [18a9c5a](https://github.com/NixOS/nixpkgs/commit/18a9c5aeff35651d4bfb99e5197c0f17f8b96f47) confuses me, please elaborate

I changed this commit and added the dependencies back. Now they are only added to `buildInputs` on darwin hosts.
