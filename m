From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Fri, 30 May 2025 06:14:20 +0000
Message-ID: <411966.c2921337801@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#issuecomment-2921337801
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The same assertion argument could be made for any other options, e.g., systemdSupport to false: don't be surprised if systemd integration stops working.

There is a **big** difference between enabling or disabling systemdSupport - and changing the block size: You can't go back. Once you have data, you can not change the block size anymore, because the on disk format is incompatible.

We should at least test what happens if you do that - does PostgreSQL give you a nice warning at startup? Then we can probably keep it as is, we already have a comment above the options telling users to be aware of the consequences. But if anything bad happens to the existing cluster data... then we'd need to do more. I doubt the latter, but it would be good to confirm.
