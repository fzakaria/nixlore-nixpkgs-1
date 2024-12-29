From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 29 Dec 2024 10:15:08 +0000
Message-ID: <368739.c2564676733@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564676733
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say this is an often-observed BtrFS behaviour corner case when you have high utilisation percentage. In the narrow circles of people with a specific kind of experience it is relatively well-known. My BtrFS `/nix/` is one GiB smaller than its LVM2 volume for this specific reason (to make adding space for GC easier).

Nothing reasonable that I would expect NixOS to be doing better here, so probably not a _NixOS_ bug. Arguably a BtrFS … misfeature.

(There are reasons I use Ext4 from `/home/` and BtrFS for `/nix/` and not going to unify in either direction…)
