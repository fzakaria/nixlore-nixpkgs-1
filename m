From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{qtile,qtile-extras}: Seperate to distint tests
Date: Tue, 01 Jul 2025 10:27:30 +0000
Message-ID: <421427.c3023255679@nixpkgs.nixlore.dev>
In-Reply-To: <421427@nixpkgs.nixlore.dev>
References: <421427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421427#issuecomment-3023255679
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of(?) the tests seems to have timed out on ofborg.

Is the intent to add more assertions about the behaviors of the extras, or is it merely to make sure it still starts and performs basic functions despite having the extras?
In the latter case you could use `imports` _at the test level_ to reuse all of the non-extras test file, and then succinctly add the extras. If you're going to add more assertions, such indirections are not worth it and a bit of duplication helps with clarity.
