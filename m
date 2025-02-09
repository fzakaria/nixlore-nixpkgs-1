From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: add patch for aiorpcx 0.24 compatibility
Date: Sun, 09 Feb 2025 20:14:22 +0000
Message-ID: <380708.c2646566576@nixpkgs.nixlore.dev>
In-Reply-To: <380708@nixpkgs.nixlore.dev>
References: <380708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380708#issuecomment-2646566576
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> posPatches patches contrib/requirements/requirements.txt which you claim does not exist
> 
> is that true?

Oh damn, you're absolutely right, @prusnak   I'm not sure how I grew the impression that this file does not exist in the tarball.  It does!  But the patch cannot be applied to that file -- likely due to https://github.com/spesmilo/electrum/commit/1ee6361c7e2586b74e9680835cc51cd1ad993f81 which the patch is based upon and which changes a line nearby.

I tried to apply that conflicting commit as well, but it caused other conflicts.

I guess that the `requirements.txt` file in `contrib` directory does not affect the functionality of `electrum`, so I suggest to still simply exclude that file from the patch.  Alternatively we could include our own patch.

I've nevertheless updated the branch so the comment for the excludes directive is correct.

What do you think?
