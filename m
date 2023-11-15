From: "hensou" <hensou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: SPICE console no longer works
Date: Wed, 15 Nov 2023 18:42:20 +0000
Message-ID: <267579.c1813070603@nixpkgs.nixlore.dev>
In-Reply-To: <267579@nixpkgs.nixlore.dev>
References: <267579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267579#issuecomment-1813070603
X-GitHub-Login: hensou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @MikaelFangel, could you show me how you do this revert it?

I did like the following:

```nix
    (virt-manager.overrideAttrs (old: {
      propagatedBuildInputs = [
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
      ];

      nativeBuildInputs = lib.lists.subtractLists [ wrapGAppsHook ] old.nativeBuildInputs;
      buildInputs = lib.lists.subtractLists [
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
      ]
        old.buildInputs
      ++ [
        python3.pkgs.pygobject3
        python3.pkgs.libvirt
        python3.pkgs.libxml2
        python3.pkgs.requests
      ];

    }))
```

But since I'm not yet very familiar with nix, I was wondering if there is a right way to do that.
