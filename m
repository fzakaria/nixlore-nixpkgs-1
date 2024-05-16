From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.screen's assertion doesn't run, possibly due to confusing semantics around mkIf?
Date: Thu, 16 May 2024 13:08:59 +0000
Message-ID: <312194.c2115205871@nixpkgs.nixlore.dev>
In-Reply-To: <312194@nixpkgs.nixlore.dev>
References: <312194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312194#issuecomment-2115205871
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think I see what's going on.

`{ foo = 1; } // mkIf true { bar = 1; };` is mixing a plain attrset (LHS) with a NixOS option if attrset (RHS), which is an invalid operation.

This assertion just won't work.

There's presumably a way to do this in https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix that does the right thing.
