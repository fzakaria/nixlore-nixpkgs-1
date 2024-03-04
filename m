From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Mon, 04 Mar 2024 02:15:52 +0000
Message-ID: <286360.c1975534622@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1975534622
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just how bind mounts get reported by `mount`. The "source" of any bind mount is just the source of the original file system it's bound from, and the source of the proc filesystem is set to the dummy value `proc`.

If you bind mount `/foo/bar` onto `/bar`, and `/foo` is mounted from `/dev/sda1`, then mount will show an entry like `/dev/sda1 on /bar type <whatever>`.

So in short, working as expected for a bind mount.
