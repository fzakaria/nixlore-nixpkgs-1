From: "jarrodsfarrell" <jarrodsfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: SPICE console no longer works
Date: Fri, 17 Nov 2023 00:02:56 +0000
Message-ID: <267579.c1815519722@nixpkgs.nixlore.dev>
In-Reply-To: <267579@nixpkgs.nixlore.dev>
References: <267579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267579#issuecomment-1815519722
X-GitHub-Login: jarrodsfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone that needs this _now_ for some reason, here's the following you can put into your `environment.systemPackages` or wherever else.
```nix
# PR: 267722
(virt-manager.overrideAttrs (old: {
  nativeBuildInputs = old.nativeBuildInputs ++ [wrapGAppsHook];
  buildInputs = lib.lists.subtractLists [wrapGAppsHook] old.buildInputs ++ [
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
  ];
}))
```
