From: "KawaiiKraken" <KawaiiKraken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doas with nixos-rebuild --use-remote-sudo
Date: Wed, 23 Sep 2026 18:40:02 +0000
Message-ID: <275018.c5800738653@nixpkgs.nixlore.dev>
In-Reply-To: <275018@nixpkgs.nixlore.dev>
References: <275018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275018#issuecomment-5800738653
X-GitHub-Login: KawaiiKraken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to dig a bit into [nixos-rebuild code](https://github.com/NixOS/nixpkgs/blob/dc8347bb64a696267ae3b548748d6b30f0a81e43/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py#L56) but from what I can tell (a bit of spaghetti code & i couldnt find docs for it) the way it switches to a configuration is via `nix-env -p /nix/var/nix/profiles/system --set result` where `result` is the output of `nixos-rebuild build` (please correct me if im wrong on any of this). 

TLDR:

```nix
doas.extraRules = [{
    users = [ "username" ];
    keepEnv = true;
    noPass = true;
    cmd = "/run/current-system/sw/bin/nix-env";
    args = [
        "-p"
        "/nix/var/nix/profiles/system"
        "--set"
        "result"
    ];
}];
```

```sh
nixos-rebuild build --flake .
doas /run/current-system/sw/bin/nix-env -p /nix/var/nix/profiles/system --set result
```

This example should be pretty trivial to modify - no shim needed!
