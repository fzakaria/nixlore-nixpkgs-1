From: "jessie-ross" <jessie-ross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: fix fish db does not exist error
Date: Sun, 15 Jun 2025 08:28:24 +0000
Message-ID: <408910.c2973587345@nixpkgs.nixlore.dev>
In-Reply-To: <408910@nixpkgs.nixlore.dev>
References: <408910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408910#issuecomment-2973587345
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought of handling the missing file in command-not-found explicitly but opted against it as it would not be good for a tool to fail silently and we must return 127 if the command is not available.

Try out https://github.com/NixOS/nixpkgs/pull/416425, the `command-not-found.pl` will return 127 itself, and the shell wrapper functions will return the exit code of the last command run (the perl script.)
