From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire not applying extra config after upgrade
Date: Fri, 22 Mar 2024 21:11:26 +0000
Message-ID: <298158.c2015933863@nixpkgs.nixlore.dev>
In-Reply-To: <298158@nixpkgs.nixlore.dev>
References: <298158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298158#issuecomment-2015933863
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the easier way is probably not trying to nixify the pipewire-json:

```nix
services.pipewire.configPackages = [
  (pkgs.writeTextDir "share/pipewire/foo/bar.conf" ''
    -- contents here
  '')
];
```

so you can keep it as a string
