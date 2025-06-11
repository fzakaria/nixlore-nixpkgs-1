From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: no easy/convenient way to build from a fork or untagged commit
Date: Wed, 11 Jun 2025 22:10:36 +0000
Message-ID: <415969.c2964421295@nixpkgs.nixlore.dev>
In-Reply-To: <415969@nixpkgs.nixlore.dev>
References: <415969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415969#issuecomment-2964421295
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building from a fork/arbitrary commit is possible with `overrideBundleAttrs`, `overrideCniPluginsAttrs` and `overrideContainerdAttrs`. This is unfortunately more complicated than for other derivations because k3s is built from multiple derivations. It should work with something like the following 

```nix
  services.k3s.package = pkgs.k3s.override {
    overrideBundleAttrs = {
      src = pkgs.fetchgit {
        url = "https://github.com/k3s-io/k3s";
        rev = "7837d29269970088eaa019a2d7e61ecdfb68d985";
        sha256 = "sha256-8voWwI3dWzG3E8TJet0m+TcMialM16AZA1/fMPH/DnY=";
      };
      vendorHash = "sha256-Wgla9Cyq5U9Q0xs/C/iyAMwHkIug7ernl7w5mn3gSco=";
    };
  };
```

You're also right that this isn't documented currently
