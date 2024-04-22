From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.trivial: rename NIX_ABORT_ON_WARN to NIXPKGS_ABORT_ON_WARN
Date: Mon, 22 Apr 2024 17:45:59 +0000
Message-ID: <306026.r2015438576@nixpkgs.nixlore.dev>
In-Reply-To: <306026@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026#pullrequestreview-2015438576
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just minor thoughts, but overall this is looking good to me! This is a really tricky change, but your explanation makes a lot of sense!

The multiple messages for Flakes can be fixed by putting the `builtins.trace` before even the `{ lib }:` part of the file (`builtins.trace "..." ({ lib }: ...)`). But this does feel a bit too ugly..

So indeed I think it would be better to figure out why the Flake handling appears to import `lib` that many times. But this can be done in a separate PR :)

Ping @roberth as the one who introduced this environment variable
