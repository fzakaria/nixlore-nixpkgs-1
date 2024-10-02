From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Wed, 02 Oct 2024 12:02:28 +0000
Message-ID: <345899.c2388470248@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#issuecomment-2388470248
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`isContainer` is far reaching in implications, much further than it was ever intended

people use this value for all sorts of containers, not just `nspawn`, so at bare minimum we should consider this a _potentially_ breaking change...

release notes would be good, but let's see if we can test this change out on a bunch of different container technologies and see if there is any impact?

does `arion` depend on this? what about `incus`? etc...

cc @adamcstephens for informational purposes
