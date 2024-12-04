From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Wed, 04 Dec 2024 08:27:44 +0000
Message-ID: <360640.r2477653305@nixpkgs.nixlore.dev>
In-Reply-To: <360640@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#pullrequestreview-2477653305
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, changes LGTM and GUI opens.

Some nits, feel free to ignore if you feel it is not important or out of scope:
- currently the `bin` folder not only contains `Lumafly`, but a bunch of DLLs that doesn't need to be there and can cause conflicts with other packages having the same DLLs which is not that unlikely. To fix it you can add this: `executables = [ "Lumafly" ];`
- format the changed file: `nix run nixpkgs/nixos-unstable#nixfmt-rfc-style -- -- pkgs/by-name/lu/lumafly/package.nix`
- the desktop item's `comment` references a `meta` attribute, in case someone changes `meta.description` (eg. in a treewide commit affecting many 100s of packages), this package would be rebuilt which shouldn't happen. Consider hard coding it
- in `fetchFromGitHub`'s `rev` specify that we expect a git tag: `rev = "refs/tags/v${version}";`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 360640`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lumafly

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
