From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian does not work with Electron 25 with `NIXOS_OZONE_WL`
Date: Fri, 27 Oct 2023 14:07:08 +0000
Message-ID: <263764.c1782979513@nixpkgs.nixlore.dev>
In-Reply-To: <263764@nixpkgs.nixlore.dev>
References: <263764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263764#issuecomment-1782979513
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the security concerns, I suggest leaving the default electron to what upstream uses.

Those on wayland will have to  both override electron and [add it to `permittedInsecurePackages`](https://discourse.nixos.org/t/how-to-permit-insecure-package-as-input-to-another-package/19960). Something like the following snippets works for me:

```nix
# In overlay
(final: prev: {
  obsidian-wayland = prev.obsidian.override {electron = final.electron_24;};
})
# In config
nixpkgs.config = {
  allowUnfree = true;
  permittedInsecurePackages = [
    "electron-24.8.6"
  ];
};
environment.systemPackages = with pkgs; [ obsidian-wayland ];
```

Hopefully upstream will release a fixed version soon.
