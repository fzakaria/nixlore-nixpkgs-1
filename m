From: "bjackman" <bjackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Mon, 02 Jun 2025 13:25:12 +0000
Message-ID: <408168.c2930715507@nixpkgs.nixlore.dev>
In-Reply-To: <408168@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#issuecomment-2930715507
X-GitHub-Login: bjackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right yeah this is just a foible of `writeShellApplication` and `shellcheck`. Turns out shellcheck wants to read the files you source too so you have to make those available to it.

So to take advantage of this you do need to use some different logic for wrapping up the script, or you need to extend `writeShellApplication`. But this PR does do what it's supposed to do.
