From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: fail more helpfully on forbidden dependencies
Date: Sun, 29 Oct 2023 07:19:49 +0000
Message-ID: <262047.c1784020186@nixpkgs.nixlore.dev>
In-Reply-To: <262047@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047#issuecomment-1784020186
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test activation

> Is there actually a good way to test build failures?

Actually `nixos/modules/system/activation/test.nix` has an example of `testBuildFailure`, but that function just turns a failing [`builder` (Nix)](https://nixos.org/manual/nix/stable/language/derivations#attr-builder) into one that succeeds and writes the log to `$out`. It can't flip Nix's built-in checks that run after realisation.
So it's great for testing the `testers`, but not for this case. Perhaps you could add a VM test?
