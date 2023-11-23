From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset.fileFilter` should allow filtering by file subpath/components
Date: Thu, 23 Nov 2023 22:16:24 +0000
Message-ID: <269504.c1824963341@nixpkgs.nixlore.dev>
In-Reply-To: <269504@nixpkgs.nixlore.dev>
References: <269504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269504#issuecomment-1824963341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I can't think of a good motivation for this right now. In fact I can only think of a reason why we shouldn't do this:

People might try this:
```nix
lib.fileset.fileFilter (file:
  head file.components == ".git"
) ./.
```

But that's really bad for performance.
