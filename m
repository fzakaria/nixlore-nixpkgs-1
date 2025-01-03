From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 03 Jan 2025 11:50:34 +0000
Message-ID: <368739.c2569106247@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2569106247
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 
I fixed the issue!

I even know how to reproduce it now!
I am pretty sure its a bug.

so to explain i went through the `logs`
and what happened was,
i use neovim on this Laptop (Idk if i mention its a Laptop)

And i had kept opened multiples windows of `kitty` 
in which 4 of them were of `neovim`,
2 of them have importance here:
One of them was `sudo` 
while other one was normal user.
both of which opened `configuration.nix` of _nixos_

Just incase to let you know (pretty sure you obv do)
`Sudo nvim configuration.nix` opens `read-write`
while `nvim configuration.nix` opens `read-only`.

Now I had opened another tab of `Kitty`
in which i did `sudo nixos-rebuild switch`

and in that moment my Laptop hanged and i stupidly just forgot about it
and force shutdowned it
which bugged `neovim` somehow
and i saw and tailed the error 
and found out i need to clear 
`/root/.local/state/nvim/shada/`

After clearing this out, 
i was now able to do 
`sudo nixos-rebuild switch`

This can be reproduced again as well
Since in my 11 tries i succeeded 1 times
where you have to do the exact same steps above

IDK whether you need to keep 2 `nvim` tabs of `configuration.nix` open or not
but you need to somehow forcefully freeze/lag your laptop somehow,
and forcefully shutdown..

Simply Force shutdown while Laptop is normal (not frozen) doesn't seem to bug it out for me in my 11 tries..

and when you restart whalaa!
you cant use `sudo nixos-rebuild switch` or `sudo btrfs balance` or even copy paste from `neovim`!!
also `clipse` also gets broken as a side product for some reason but can easily be fixed by clearing the stored copied stuff.
