From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: containerd crashes "failed to recover state: failed to get metadata for stored sandbox"
Date: Sun, 23 Mar 2025 11:01:23 +0000
Message-ID: <391969.c2746147073@nixpkgs.nixlore.dev>
In-Reply-To: <391969@nixpkgs.nixlore.dev>
References: <391969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391969#issuecomment-2746147073
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possible workaround is to overwrite the k3s sources with the master branch, i.e.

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

This will pull in the latest k3s sources and thus build k3s with containerd `2.0.4` bundled in.
