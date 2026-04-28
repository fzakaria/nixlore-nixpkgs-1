From: "skynet-gh" <skynet-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Tue, 28 Apr 2026 01:12:29 +0000
Message-ID: <349734.c4331630726@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-4331630726
X-GitHub-Login: skynet-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zackw it's possible to do with `system.autoUpgrade`:

```nix
system = {
  autoUpgrade = {
    flake = "/etc/nixos";
    flags = [
      "--update-input" "home-manager"
      "--update-input" "nixpkgs"
      # etc. for each input...
      "--recreate-lock-file"
      "-L"
    ];
  };
};
```
the problem is you get these warnings:
```
warning: '--recreate-lock-file' is deprecated and will be removed in a future version; use 'nix flake update' instead.
warning: '--update-input' is a deprecated alias for 'flake update' and will be removed in a future version.
```
it looks like `--update-input` is no longer being removed, based on what [RomeoV posted](https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-4331375876)
but that still leaves the `--recreate-lock-file` being removed in the future issue.

I guess worst case I'd add a `.service` that runs before `nixos-upgrade` that runs `nix flake update`. But hopefully that functionality gets added to `autoUpgrade`.
