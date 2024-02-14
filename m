From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Wed, 14 Feb 2024 18:56:52 +0000
Message-ID: <288691.r1881033565@nixpkgs.nixlore.dev>
In-Reply-To: <288691@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#pullrequestreview-1881033565
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me start with some higher level notes.

A rewrite of the python script into a scheme script would be the most important issue. As in the chicken package parser, the `read` function of scheme would do the most heavy lifting. That should also cut the length of that update script in more than half.

We have a commented line `# akku update` in the update script. Who ever runs that update script should have a recent copy of the index, but I am not a fan of modifying user home directory files from an updater script.

I have found that the url, that `akku update` uses to pull the index is just https://archive.akkuscm.org/archive/Akku-index.scm . We could use something like `curl -sSf https://archive.akkuscm.org/archive/Akku-index.scm | ./parse_akku.scm` to generate the toml file. That has the advantage to not leave files around but once that url moves, the script will break. I doubt, that this url will change that often though.

At the end, one test would be great where some package pulls in at least one dependency. Just to verify the basic functionality. A possible usage of these packages from chicken would also be great, but we can leave that up for later. And it also deserves a release note, once we are done.

And you can also add me as a maintainer here.
