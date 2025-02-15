From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: add libGL to wrapped qt app
Date: Sat, 15 Feb 2025 07:00:09 +0000
Message-ID: <378464.c2660779731@nixpkgs.nixlore.dev>
In-Reply-To: <378464@nixpkgs.nixlore.dev>
References: <378464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378464#issuecomment-2660779731
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this PR as I have no idea what I'm doing here. Compilation takes ~45min for me and I had a hard time combining my compiled binaries with my running system. I copied the changes in this PR into my host configuration a la 

```nix
  virtualisation.virtualbox.host.package = pkgs.virtualbox.overrideAttrs
    (oldAttrs:
      let
        #headless = false;
        #enableHardening = false;
        #inherit (pkgs) lib libGL vulkan-loader;
        #inherit (pkgs.lib) optionalString;
      in {
        preFixup = ...
      });
```

but was unable to get it working.
