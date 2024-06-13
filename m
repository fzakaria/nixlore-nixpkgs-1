From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux builder forced to host platform system instead of it's package variant
Date: Thu, 13 Jun 2024 02:12:56 +0000
Message-ID: <313784.c2164221503@nixpkgs.nixlore.dev>
In-Reply-To: <313784@nixpkgs.nixlore.dev>
References: <313784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313784#issuecomment-2164221503
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the qemu binary is set correctly in the builders, in this file: https://github.com/NixOS/nixpkgs/blob/7950c8d688ebb5c751a1314ca723df2a8e3ca536/nixos/modules/virtualisation/qemu-vm.nix#L685

I was also having this problem, and found this issue while looking into it.  But I realized the result is being caused by these lines in nix-darwin:
```
  builderWithOverrides = cfg.package.override {
    modules = [ cfg.config ];
  };
```
(https://github.com/LnL7/nix-darwin/blob/master/modules/nix/linux-builder.nix#L10-L12)

That looks fine, but the builder package we're trying to use is also created using override!
```nix
  linux-builder-x86_64 = self.linux-builder.override {
    modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; } ];
  };
```

So the `override` in nix-darwin is overriding the `override` in nixpkgs, making the resulting package have the default hostPlatform.

You can work around this by setting that value in your nix darwin config, like this:
```
 nix.linux-builder = {
  enable = true;
  package = pkgs.darwin.linux-builder-x86_64; # This line currently doesn't matter! But see my linked PR.
  systems = ["x86_64-linux"]; # set this to make nix on your laptop send the right kinds of derivations to the builder
  config.nixpkgs.hostPlatform = "x86_64-linux"; # This is what nix-darwin is removing, and what you need to add back 
};
```

I've opened a pull request to make this work the way we expected it to: https://github.com/LnL7/nix-darwin/pull/974

Thank you for this issue, it confirmed that I wasn't the only person having this problem, and led me to find the cause. 😄
