From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Sun, 17 Dec 2023 11:48:41 +0000
Message-ID: <273383.c1859148391@nixpkgs.nixlore.dev>
In-Reply-To: <273383@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#issuecomment-1859148391
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand nixpkgs-review. How does it eat up all of my 15.5 GiB of RAM plus several GiB of swap? Twice! It takes like 15 minutes just to test this simple PR 😑

Likely the [ofborg eval](https://gist.github.com/GrahamcOfBorg/8af36b33e6020d907ed477301c5f527a) hasn't completed yet, meaning nixpkgs-review will have to evaluate the whole of nixpkgs to figure out which outPaths has changed. In the future this might get massively sped up with https://github.com/nix-community/nix-eval-jobs

> Why does ofborg try to compile for aarch64-darwin, if `meta.platforms` is set to `lib.platforms.linux`?

The jobs are always queued, but the darwin builder skips the build when it gets to it.
