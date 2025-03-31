From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk: cannot create afp files
Date: Mon, 31 Mar 2025 13:08:35 +0000
Message-ID: <389617.c2766178566@nixpkgs.nixlore.dev>
In-Reply-To: <389617@nixpkgs.nixlore.dev>
References: <389617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389617#issuecomment-2766178566
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @kfiz you're right! Talked to @rdmark and the new option when moved from 3 to 4 is `-Dwith-statedir-path=...` - what would be the right location in nixos for this? 4.2.0 was just released so we could do the update and this fix in the same PR. Also if the `--localstatedir` isn't respected at runtime for some files it might be a bug in netatalk?

I would assume `/var/lib/netatalk` is the right place for this. But I think this is not writeable during`buildphase`. If this doesn't work, you could check what was in the patch file I mentioned above. Looking at the diff of your commit I think both were necessary, the `--localstatedir` flag and the patch.
