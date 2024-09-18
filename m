From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seabios: build non-CSM version for use by incus, lxd, etc?
Date: Wed, 18 Sep 2024 13:57:20 +0000
Message-ID: <342650.c2358547071@nixpkgs.nixlore.dev>
In-Reply-To: <342650@nixpkgs.nixlore.dev>
References: <342650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342650#issuecomment-2358547071
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m curious how you got non-UEFI VMs in incus. I didn’t realize that was a thing. :)

`security.secureboot = false` and `security.csm = true` instance options seem to do it - I'm not sure it's a hugely well documentated capability! (Despite the option name, it doesn't use CSM in recent versions for the above reasons.)

Anderson's PR looks good - to add it to incus it just seems to need a symlink to `seabios.bin` dropped in the link farm directory that has already the OVMF files?
