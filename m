From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Sun, 14 Jul 2024 17:36:31 +0000
Message-ID: <327063.c2227423447@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2227423447
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just tried using the Cargo.lock from `src` on a random package that has git dependencies and it works (the package builds successfully at least). Is there any drawback for doing this?

That's IFD (Import From Derivation), which is not supported in Nixpkgs because ~~Nix 2.3 doesn't support it~~ (?) and it would introduce extra overhead to hydra. If you commit this code to Nixpkgs, CI will fail immediately.
