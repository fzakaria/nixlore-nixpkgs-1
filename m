From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 08 Jan 2025 18:12:51 +0000
Message-ID: <368739.c2578320174@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2578320174
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: size — do you use Nix store optimisation? Hardlinks are hard to track correctly in terms of content size.

I only did it once in the beginning of nixos but couldn't do it after the issue of no space left on device.

> Do you have anything in user profiles? What is the `/nix/` size according to `du -sh`?

Does the rust and python packages which i have installed in nix-shell come under user profiles?
I don't think python should be coming in / folder since i keep the packages in venv using pip (which is the reason i updated pip)
but not so sure about rust.

Running `du -sh` i got strange results:
```
du -sh /nix/
27G	/nix/
```
My partition size itself is max 25gb (not sure now but definitely not more than that)

> I would recommend `ncdu` for looking at what else might be consuming space on `/`. (At least if your store is ≈10GiB and it is unclear where the other ten come from)

Even over here its the same..
![image](https://github.com/user-attachments/assets/aebf3517-b8ad-48c9-93c1-fd6842b46208)

> Re: pip: maybe follow GitHub suggestion and ask for review from Martin Weinelt

Thank you for your suggestion, will definitely do that!

> Re: Termius — maybe wait a bit more, yeah. But at least this shouldn't accumulate merge conflicts, or does it?

Yep, this wouldn't accumulate merge conflicts so will wait a bit more as you said.
