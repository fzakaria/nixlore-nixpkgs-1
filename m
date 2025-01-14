From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Tue, 14 Jan 2025 12:27:56 +0000
Message-ID: <368739.c2589785938@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2589785938
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I am back!
and i am glad and not glad to say that 
"I F#%Ked up"
I did almost everything correctly except i had kept
`   "/".options = [ "compress=zstd"];`
in my `configuration.nix`
Which i didn't remember
and just before that did `nix-collect-garbage -d`to basically make it as light as possible to transfer my partitions to lvm partition
but this was my biggest mistake
and turned out it messed my entire root
I re-installed the nixos multiple times and
i wasted 3 hours to figure out where the mistake was only to finally find out i kept that while my root was ext4 🥲

Anyway,
> `/tmp` is where Nix builds go, and also in my case some temporary downloads which might be pretty large. You probably don't want 40GiB `/tmp` like mine…

Yeah i kept 10Gib for now.. (Couldnt see your message due to this issue)

> PostgreSQL data lives in `/var/db`. I have 10 MiB or so currently used in `/var/`. But maybe NixOS puts a bit more stuff there, oh, and also `/var/log` will be large (not sure how large, as NixOS uses `journald` and I don't)

I have kept 4.8 gb for now but if i remember correctly my previous root took up around 9Gb for `var`
Should i increase this?
