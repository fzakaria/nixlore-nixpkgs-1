From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Release notes generator
Date: Sun, 22 Oct 2023 17:43:21 +0000
Message-ID: <262296.c1774155200@nixpkgs.nixlore.dev>
In-Reply-To: <262296@nixpkgs.nixlore.dev>
References: <262296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262296#issuecomment-1774155200
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae Thanks for clarifying. I think we do agree on a path forward where we render the contents from metadata (in fact I wanted already to start doing so for the "New services" section, as it barely adds any editing beyond the package `meta.description` for most entries).

The points you are making are valid, but they are problems already existing with the current release notes setup. First, contributors already add list entries to the release notes, so it's the correct assumption to make to have a clean transition to have reassembled notes. And second, the existing section already split logical units into sections that are far apart from each other.

> as it stands it makes writing release notes harder, not easier (and doesn't solve the problem of merge conflicts, they're just in different files now)

This approach does get rid of merge conflicts for contributors. In the current state they can arise when two contributors add an entry to the same position of a list concurrently. I don't think it is a bad trade-off to ask people to add entries on files instead of a common relative big file. Contributors won't be interfering with each other's entries after the change, only with the release editor.
