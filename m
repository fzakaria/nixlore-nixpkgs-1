From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Mon, 15 Dec 2025 01:42:35 +0000
Message-ID: <423262.c3652570795@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3652570795
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i noticed that this command persistently sets the `blob:none` filter on the remote.

Yes, that's how it works. More here. https://github.blog/open-source/git/get-up-to-speed-with-partial-clone-and-shallow-clone/

You might be able to speed things up further with just cloning via `--single-branch`, seems to save ~0.4GB of downloads and ~0.3GB of disk space. This assumes you're PRing against `master` (which is a reasonable assumption for first-time PRs).
