From: "x3lfyn" <x3lfyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Sat, 24 Aug 2024 11:30:31 +0000
Message-ID: <313760.c2308361646@nixpkgs.nixlore.dev>
In-Reply-To: <313760@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#issuecomment-2308361646
X-GitHub-Login: x3lfyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I would say for the baseline use `passthru` as to creating another package will be a lot of maintaining plus it makes it harder to browse in the Nixpkgs repo.

there are 2 problems:
- new packages can't be created in `top-level/all-packages.nix`, only in `by-name` folders
- expressions that point outside of package's folder are prohibited in `by-name` folders

so i can't just create separate baseline package that shares logic with default package due to this limitations

correct me if i'm wrong and there is some better way to share logic between two packages
