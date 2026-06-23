From: "music-cat-bread" <music-cat-bread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tofi doesn't have a hook to clear the cache after installation of a new program
Date: Tue, 23 Jun 2026 19:30:34 +0000
Message-ID: <336432.c4782741461@nixpkgs.nixlore.dev>
In-Reply-To: <336432@nixpkgs.nixlore.dev>
References: <336432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336432#issuecomment-4782741461
X-GitHub-Login: music-cat-bread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone with this problem, you can this to your configuration.nix to delete the old cache on system boot/nixos-rebuilt swtich.
```
system.userActivationScripts.regenerateTofiCache.text =
  ''
    if [[ -d $XDG_CACHE_HOME ]]; then
      tofi_cache=$XDG_CACHE_HOME/tofi-drun
    else
      tofi_cache=$HOME/.cache/tofi-drun
    fi
    [[ -f "$tofi_cache" ]] && rm "$tofi_cache"
  '';
```
