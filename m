From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 23 Feb 2026 00:04:27 +0000
Message-ID: <376299.c3941957934@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-3941957934
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For this I have the check with other apps that use bun and see if it's globally producing `.npm` files. Personally someone had a [solution here](https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2756512338), but I don't like the use of the arbitrary & seems malicious dd command personally, unless it's okay to use it for this case so I have asked @winterqt to review it, before I go ahead and add it.

The dd command is just writing 4 bytes at offset 96 in the file. Which does fit very nicely with my diff where I found the difference at 0x60. This would be valid as long as we assume that the position of the timestamp is always at that static offset and that we are dealing with a 4 byte little endian encoded unix timestamp. Considering that there were 4 trailing 0 bytes, we might be dealing with an 8 byte value.

We definitely need to look into the binary format. 

Also I don't expect the second command restoring the date to really work since it seems to try to read the current date via the date command.
