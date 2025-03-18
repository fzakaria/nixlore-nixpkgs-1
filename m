From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Tue, 18 Mar 2025 13:03:57 +0000
Message-ID: <389585.r2694411109@nixpkgs.nixlore.dev>
In-Reply-To: <389585@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#pullrequestreview-2694411109
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know too much about VSCode. I do have some high-level pieces of feedback, none of which are blocking, just thoughts.

1. maintainer scripts tend to go in the maintainers directory.
2. class methods which call `sys.exit` are not well behaved. consider having the main function catch the relevant exceptions and return an int, which then only in the `if __name__ == '__main__'` section turns into `sys.exit`. This enables unit testing!
3. is this a class or is it a set of functions? the constructor looks like a `main` function.
4. tests would be excellent.
5. have you considered developing this in a repository rather than in nixpkgs, then packaging it for nixpkgs?
6. the mix of environment variables (`UPDATE_NIX_ATTR_PATH`) and command line parameters doesn't sit right with me. Prefer to make them all command line parameters.
7. a top-level doc comment would be excellent, **especially** describing how this script ought to be integrated into `passthru.updateScript`
