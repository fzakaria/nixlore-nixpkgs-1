From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Thu, 21 Aug 2025 14:54:11 +0000
Message-ID: <398523.c3210945925@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3210945925
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is not the config being switched to, but the currently running system. This is why you still experienced the issue when you removed automount from your config: it was still automounted on the running system.

I think something similar is happening with btrfs, since you are using snapraid. I'm not able to figure out where the systemd mount comes from with snapraid (though I don't use it), but it is also a program-backed mount similar to CIFS so that might be the cause.

I am also experiencing this with NFS, which lines up with my theory.
