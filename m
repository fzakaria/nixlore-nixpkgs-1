From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add concatMapAttrsToList
Date: Sun, 05 Jan 2025 07:14:05 +0000
Message-ID: <369146.c2571528217@nixpkgs.nixlore.dev>
In-Reply-To: <369146@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146#issuecomment-2571528217
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the rationale is efficient map-filter over an attrset into a list (it's probably useful for other things, but that's the main use-case).

Efficiency, okay. Yes, this does save an allocation relative to using `lib.mapAttrsToList` with `concatLists`.

Do you expect to use this somewhere that is called enough times or on a large enough attrset for that to make any sort of noticeable difference? There are a few places in Nixpkgs where the `concatLists (mapAttrsToList ...)` combo could be replaced with this; I tried replacing one that I thought would be most impactful (in `nixos/lib/systemd-lib.nix`, part of the code that generates the text of unit files) with your implementation and while it made some difference, we're talking hundredths of a percent in metrics targeting this change specifically. I'm not convinced that's a gain worth increasing the number of library functions new folks have to wade through.

(The number of bytes used by lists, in my benchmark of evaluating my local configuration, went down from 23,018,728 to 23,015,560. Count of concatenations went down from 439,757 to 439,513. Time elapsed for `nix-instantiate '<nixpkgs/nixos>' -A system --eval`, averaged over 100 runs with hyperfine, went from 6.883 s ±0.065 s to 6.892 s ±0.061 s—no observable change, in other words.)

`mapAttrsToList` is used in many more places than this extension of it would be, and so it has an easier time earning its place in the library.
