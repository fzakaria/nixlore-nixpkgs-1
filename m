From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs boot decryption wont work with initrd.systemd enabled
Date: Wed, 19 Jun 2024 20:24:56 +0000
Message-ID: <320540.c2179416370@nixpkgs.nixlore.dev>
In-Reply-To: <320540@nixpkgs.nixlore.dev>
References: <320540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320540#issuecomment-2179416370
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you're right, i was using the full device path which didn't work. switching to UUID schema fixed it

Do you mean the other way around? The other issue says that `device = "UUID=...";` *does not work* with systemd, so switching *to* it should have been broken. `device = "/dev/disk/by-uuid/...;` is what *does* work.
