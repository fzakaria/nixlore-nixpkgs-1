From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Clarify library dependent incluson criterion
Date: Tue, 15 Jul 2025 15:52:53 +0000
Message-ID: <425473.c3074233632@nixpkgs.nixlore.dev>
In-Reply-To: <425473@nixpkgs.nixlore.dev>
References: <425473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425473#issuecomment-3074233632
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are there reasons for why we should run this via passthru.tests as opposed to during the checkPhase?

Yes: having it be its own separate derivation helps test that e.g. cmake can find the package.

I didn't consider a library that has its own built-in test suite. In that case I still don't that requirement should be waived, as we should still make sure that everything on the nix builder side works properly.
