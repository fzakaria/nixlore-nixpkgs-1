From: "v411e" <v411e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_alsa-ucm-conf:_1.2.12_=E2=86=92_1.2.14?=
Date: Thu, 17 Jul 2025 11:45:41 +0000
Message-ID: <414818.c3083747584@nixpkgs.nixlore.dev>
In-Reply-To: <414818@nixpkgs.nixlore.dev>
References: <414818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414818#issuecomment-3083747584
X-GitHub-Login: v411e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sound did not work on my ThinkPad X9 15 with 1.2.12.

Now, I am using 1.2.14 which works great.

My config-part for reference @LeonHellqvist
```nix
{
  inputs = {
    alsa-ucm-conf-pr.url = "github:illdefined/nixpkgs/alsa-ucm-conf";
  );
}
```

```nix
let
  # Custom package for alsa-ucm-conf 1.2.14
  # Can be removed when 1.2.14 gets included in nixpkgs
  alsa-ucm-conf-latest = inputs.alsa-ucm-conf-pr.legacyPackages."x86_64-linux".alsa-ucm-conf;
in
{
  environment.systemPackages = [
    alsa-ucm-conf-latest
  ];
  environment.sessionVariables.ALSA_CONFIG_UCM2 = "${alsa-ucm-conf-latest}/share/alsa/ucm2";
}
```
