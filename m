From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Remove top level `with lib;` and `with import ...` in `pkgs/top-level/`
Date: Sat, 09 Mar 2024 00:18:15 +0000
Message-ID: <293835.c1986592197@nixpkgs.nixlore.dev>
In-Reply-To: <293835@nixpkgs.nixlore.dev>
References: <293835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293835#issuecomment-1986592197
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol, good question:

> How am I supposed [to review] all these changes?

Yeah, it's a little difficult through the web UI of GitHub.

Here's how I concocted them. Maybe that'll help with review.

1. Whenever there is a `with <expr>` statement, whatever is in `<expr>` must be an attrset, and whatever values that attrset has are exposed to the scope that the `with` covers. If the with is at the top level, that's going to be the rest of the file, usually.
2. To remove the `with`, two steps are required:
    1. Discover all the values from the `<expr>` attrset
    2. Find which of those are being used in the file.
3. In the case of `with lib`, we can find those values with [`nix eval --json --apply builtins.attrNames nixpkgs#lib`](https://gist.github.com/philiptaron/04326000d5ff20cb72c2805efd09701c).
4. I ran `rg -wof /tmp/lib.nix.names` on (say) [pkgs/top-level/kodi-packages.nix](https://github.com/NixOS/nixpkgs/pull/293835/commits/fec9460e07d797a6d77e6aaf89d5ee4bc8545299)
5. I took the names and I put them in a let block at the same level as the `with` used to be.
6. If there were any uses of `lib.` that corresponded with one of those names, I removed the `lib.`. This is not strictly necessary, but it's both nice -- there's one way of referring to the same symbol, rather than two ways -- and it's slightly more performant, [as I understand it](https://github.com/NixOS/nix/issues/9592).

For the users of `release-lib.nix`, I did similarly.

1. I generated the list of attributes coming from `release-lib.nix`.
    * `$ nix eval --impure --json --apply builtins.attrNames --expr 'import ./pkgs/top-level/release-lib.nix { supportedSystems = null; }' | jq -r '.[]'` yields [these names.](https://gist.github.com/philiptaron/f003e177099e864e4db616045deabbb5)
2. For each of the names, I checked whether there was any mention outside of `release-lib.nix` whatsoever. These names failed that test:
   1. _mapTestOnHelper
   2. crossMaintainers
   3. mkPkgsFor
3. I used the "explicit inherit" technique to just have exactly the set of items that ought to be exported be exported.
4. In the users, I created a variable for the `release-lib.nix` import, then did the same `rg -wof /tmp/release-lib.nix.names` on the file to see what names each file used.

For the top-level files, I did this:
```
nix-instantiate  --eval pkgs/top-level/release.nix --arg supportedSystems '[ "x86-64-linux" ]'
```
Finally, wherever there was a chance to run the file directly -- most of the release*.nix files say how to run them -- I did so, Ctrl-C'ing the process once I was sure it had gotten through evaluating the top-level file.
