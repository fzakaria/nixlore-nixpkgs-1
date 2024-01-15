From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Mon, 15 Jan 2024 10:02:57 +0000
Message-ID: <276866.c1891779718@nixpkgs.nixlore.dev>
In-Reply-To: <276866@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#issuecomment-1891779718
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed a lot of things @mweinelt , we now have a target unit for each backup jobs, spawning services for each repository, and the pre-hook and post-hook scripts. `DynamicUser` is set to true, but the jobs have read access to all files.
For the server, I added a `ForceCommand` (that can be disabled) to check that only subcommands of `bupstash` are run, allowing for the auto init to succeed.
