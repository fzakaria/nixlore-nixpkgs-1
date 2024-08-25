From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.tmp.cleanOnBoot` is `false` by default, whereas user expectation is that NixOS cleans on boot (`true`).
Date: Sun, 25 Aug 2024 12:40:44 +0000
Message-ID: <336089.c2308818267@nixpkgs.nixlore.dev>
In-Reply-To: <336089@nixpkgs.nixlore.dev>
References: <336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336089#issuecomment-2308818267
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not, but it isn't supposed to either. `/var/tmp` isn't meant to be cleaned automatically, and according to the File Hierarchy System is suppose to be for large temporary files that aren't cleaned on boot.
Perhaps Nix its garbage collection will automatically remove the entries, I am not sure.

I have edited the config blurb to remove `tmp.cleanOnBoot`, since with a `tmpfs` it isn't necessary.
