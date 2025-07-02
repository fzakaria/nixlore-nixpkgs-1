From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghostty: slowdowns with kernel 6.15.4
Date: Wed, 02 Jul 2025 22:41:13 +0000
Message-ID: <421442.c3029533603@nixpkgs.nixlore.dev>
In-Reply-To: <421442@nixpkgs.nixlore.dev>
References: <421442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421442#issuecomment-3029533603
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO this should be treated as a kernel regression (cc [#420502](https://github.com/NixOS/nixpkgs/pull/420502)) and we should get 6.15.5 packaged and ready ASAP. In the meantime I'm not opposed to backporting the patch to force epoll, though. See [ghostty-org/ghostty#7720 (comment)](https://github.com/ghostty-org/ghostty/discussions/7720#discussioncomment-13608668)

Here is the workaround, for those lazy to open the link:
```nix
package = pkgs.ghostty.overrideAttrs (_: {
  preBuild = ''
    shopt -s globstar
    sed -i 's/^const xev = @import("xev");$/const xev = @import("xev").Epoll;/' **/*.zig
    shopt -u globstar
  '';
});
```
