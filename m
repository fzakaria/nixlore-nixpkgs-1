From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-vendor: Fix utility to merge instead of erroring out.
Date: Wed, 02 Apr 2025 15:32:05 +0000
Message-ID: <395510.c2772970189@nixpkgs.nixlore.dev>
In-Reply-To: <395510@nixpkgs.nixlore.dev>
References: <395510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395510#issuecomment-2772970189
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real fix would be https://github.com/NixOS/nixpkgs/pull/387337

The main issue is that the script is trying to merge two different revisions of the same crate to the same place.
Just blindly allowing it to combine the two directories wouldn't guarantee correctness. There is a reason two revisions are used. Maybe one has a fix for a bug. What if that bugfix gets overridden by the other revision?
