From: "smkuehnhold" <smkuehnhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Thu, 21 Dec 2023 03:59:32 +0000
Message-ID: <268299.c1865441463@nixpkgs.nixlore.dev>
In-Reply-To: <268299@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#issuecomment-1865441463
X-GitHub-Login: smkuehnhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to me that there is something wrong on yours end graphics stack, assumingly die to mixing channels. Do you pull other things from unstable/master? Possibly that is already triggered due to the dependencies here.

Ah I see. I didn't even realize that could be a problem, but that makes complete sense! (I've been mixing GUI packages from stable/unstable without much issue until now, but I guess that I was lucky things hadn't changed too much).

Overriding the package in the following way seems to have fixed it (not sure if this is the canonical way).

```nix
keymapp = nixpkgs-keymapp.legacyPackages.${system}.keymapp.override {
  inherit (pkgs) stdenv lib fetchurl autoPatchelfHook wrapGAppsHook libusb1 webkitgtk gtk3 writeShellScript makeDesktopItem copyDesktopItems;
};
```

![image](https://github.com/NixOS/nixpkgs/assets/15946089/5381cd39-2b37-4329-9624-006c7b430b92)


Sorry to derail this PR! Thanks for the help!
