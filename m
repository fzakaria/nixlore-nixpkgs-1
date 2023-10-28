From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Launcher gog's games won't install
Date: Sat, 28 Oct 2023 20:40:23 +0000
Message-ID: <262299.c1783916851@nixpkgs.nixlore.dev>
In-Reply-To: <262299@nixpkgs.nixlore.dev>
References: <262299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262299#issuecomment-1783916851
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jptrzy Could you please try changing `heroic` in your Nix config to the following and see if that fixes your problem?

```nix
(heroic.override {
  extraPkgs = (pkgs: [
    pkgs.zip
  ]);
})
```
