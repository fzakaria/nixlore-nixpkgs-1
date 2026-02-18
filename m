From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add nixpkgs-help
Date: Wed, 18 Feb 2026 09:47:21 +0000
Message-ID: <400381.r3818832582@nixpkgs.nixlore.dev>
In-Reply-To: <400381@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381#pullrequestreview-3818832582
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see this PR merged — the diff looks good to me overall.

One thing that I think still needs to be addressed is the documentation. Since this PR introduces a new option, the relevant docs should be updated as part of the change. I noted that this was mentioned in the discussion held on this PR to date.

I have one small nitpick: both `nixos-help` and `nixpkgs-help` duplicate most of the shell logic for detecting a browser and opening the index page. It would be cleaner to abstract this into a shared helper. For example, something like:

``` nix
helpScriptGenerator = scriptName: indexPath: (
  pkgs.writeShellScriptBin "${scriptName}" ''
    # Finds first executable browser in a colon-separated list.
    # (see how xdg-open defines BROWSER)
    browser="$(
      IFS=: ; for b in $BROWSER; do
        [ -n "$(type -P "$b" || true)" ] && echo "$b" && break
      done
    )"
    if [ -z "$browser" ]; then
      browser="$(type -P xdg-open || true)"
        if [ -z "$browser" ]; then
          browser="${pkgs.w3m-nographics}/bin/w3m"
        fi
      fi
    exec "$browser" "${indexPath}"
    ''
);
```
Then each script can be generated like:
``` nix
# For nixos-help
helpScript = helpScriptGenerator "nixos-help" manual.manualHTMLIndex;
```
``` nix
# For nixpkgs help
helpScript = helpScriptGenerator "nixpkgs-help" "${pkgs.nixpkgs-manual}/share/doc/nixpkgs/index.html";
```
