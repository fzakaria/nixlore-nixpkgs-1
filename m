From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 4.6.1 -> 4.7
Date: Sat, 14 Jun 2025 11:31:31 +0000
Message-ID: <416005.c2972637271@nixpkgs.nixlore.dev>
In-Reply-To: <416005@nixpkgs.nixlore.dev>
References: <416005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416005#issuecomment-2972637271
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, I can however confirm that chrony 4.7 works just fine in an actual deployment. I'm sorry for ignoring the test though.

It's failing when activating the specialization. Seems it's the `graphene-hardened` memory allocator and it only fails when memory locking is enabled.

I looked for the code emitting this warning: It's `nameserv_async.c` where thread creation fails. No idea why.
