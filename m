From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Mon, 18 Nov 2024 15:03:58 +0000
Message-ID: <266274.c2483312292@nixpkgs.nixlore.dev>
In-Reply-To: <266274@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#issuecomment-2483312292
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jschx it is possible that [`guix`](https://search.nixos.org/options?channel=unstable&show=services.guix.enable) nixos module could be enabled, and that adds a few paths to $NIX_PROFILES

```shell
echo $NIX_PROFILES
/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/rithvij /home/rithvij/.local/state/nix/profile /nix/profile /home/rithvij/.nix-profile
/home/rithvij/.guix-profile /home/rithvij/.guix-home/profile /guix/current
```

so I get this error

```bash
for profile in $NIX_PROFILES; do
  if [ -d "$profile" ]; then
    packages="$((packages + $(nix-store -q --requisites "$profile" | wc -l)))"
...

error: path '/gnu/store/92m08pzpcfsilkv2mrs7cdwc8v67y8qv-profile' is not in the Nix store
```
