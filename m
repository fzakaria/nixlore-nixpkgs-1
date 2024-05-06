From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd NOT authorized for action: access_pcsc
Date: Mon, 06 May 2024 17:08:50 +0000
Message-ID: <290926.c2096519745@nixpkgs.nixlore.dev>
In-Reply-To: <290926@nixpkgs.nixlore.dev>
References: <290926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290926#issuecomment-2096519745
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading yesterday, I had the same issue as @montchr. I believe this is a different issue than @YaroKasear's.

Some symptoms: 

- `gpg --card-status` shows `Service is not running`. Afterwards, the journal has this error `scdaemon[…]: scdaemon[3810]: pcsc_establish_context failed: internal error (0x80100001)`.
- KeepassXC cannot find the hardware key
- There are *no* mentions of polkit errors in the journal

Rolling back my flake updates fixed the issue. After checking my lock file, it seems that the issue has been introduced some time after commit 63c3a29ca82437c87573e4c6919b09a24ea61b0f.
