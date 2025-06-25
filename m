From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Wed, 25 Jun 2025 15:32:10 +0000
Message-ID: <408333.c3005216905@nixpkgs.nixlore.dev>
In-Reply-To: <408333@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#issuecomment-3005216905
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased properly this time.

And I investigated into the static libs issue - turns out we are not even doing `make <target>.static` like upstream intended; and there are some rough edges too e.g. a typo from 7 years ago that needs a fix like https://github.com/usertam/e2fsprogs/commit/a3600a4f539fc547911becc063c39fb8432fafdf, and also static support for libarchive.

I will submit more fixes to upstream and make a proper static build at some point; but let's get this PR in first.
