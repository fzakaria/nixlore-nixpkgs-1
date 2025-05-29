From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fileset: support fileFilter for file sets
Date: Thu, 29 May 2025 07:52:57 +0000
Message-ID: <411409.c2918615686@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409#issuecomment-2918615686
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that a basic intersection (exact match) with existing files will not catch additions. So you'd need to be smarter than that. But prefix based matching will also not work, that's why the code owners file supports globs. Now we need to re-implement globs in Nix... gnah.

Let me extend on that: The implementation based on virtual filesets would essentially look exactly like the `lib/tests` for maintainers and teams right now: We'd create a similar test for owners, which is based on a module to evaluate the file and does some `apply` for the `match` option. The test would apply this to the real nixpkgs files (to check for existence etc.). The actual owners ping would *apply the same module*, with the only difference that it applies it on the virtual fileset of changed files. This makes it almost trivial to implement and very extensible.
