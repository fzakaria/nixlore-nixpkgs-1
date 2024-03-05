From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Encrypted ZFS partition: very slow to boot
Date: Tue, 05 Mar 2024 18:07:16 +0000
Message-ID: <293294.c1979347869@nixpkgs.nixlore.dev>
In-Reply-To: <293294@nixpkgs.nixlore.dev>
References: <293294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293294#issuecomment-1979347869
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you're affected by the `swapon` discard policy.

If: 

- the swap partition is on an SSD device, 
- or if the swap partition is on an encrypted partition, on an SSD device, and trim/discard is enabled.

then `swapon` will trim/discard the swap partition. I don't know of a way to turn that off; My swap partition is in a LUKS container, and I also have a boot delay, as you described.

See `man swapon`
