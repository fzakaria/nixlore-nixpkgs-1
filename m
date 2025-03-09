From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: Support `system.nix` by default
Date: Sun, 09 Mar 2025 16:55:53 +0000
Message-ID: <333788.c2708960001@nixpkgs.nixlore.dev>
In-Reply-To: <333788@nixpkgs.nixlore.dev>
References: <333788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333788#issuecomment-2708960001
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2c as a big fan of "flake-less, channel-less" model: this is a great change.

Would we like to default to building `/etc/nixos/system.nix` if it exists, over building `configuration.nix`, similarly how it is [done for flakes](https://github.com/NixOS/nixpkgs/blob/1908ad1385b4dae62d7c2225d25a39006a9177bc/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L440-L444)? This would pretty much non-breaking if the priority remains: build `flake.nix` if it exists, build `system.nix` if it exists, else fall back on `configuration.nix` + `<nixpkgs/nixos>`. This approach could still break for people who happen to be using `/etc/nixos/configuration.nix`, *and* have an unrelated file named `/etc/nixos/system.nix`. Should be fine if documented in breaking changes?

Are there any plans to make  `system.nix` and the plumbing such as `lib/eval-config.nix` more of first-class citizens? Right now there's quite a big disconnect in how NixOS is built using flakes (explicit call to `lib.nixosSystem` - another variation of basically `lib/eval-config.nix`), and how it is usually built in a flake-less way (`/etc/nixos/configuration.nix` and `<nixpkgs/nixos>` inferred from the environment, these are sort of "implementation details" that users often remain ignorant of).

In other words, do we see a future where perhaps `nixos-generate-config` also generates a `/etc/nixos/system.nix` with something like:
```nix
let
  nixpkgs = <nixpkgs>; # keeping compat with the "channelful" model by default
in
import "${nixpkgs}/nixos/lib/eval-config.nix" {
  system = null;
  modules = [
    ./configuration.nix
  ];
}
```
and this becomes a supported/recommended approach?

Let me know if this issue is not a place to discuss this, I'll make a new one. I'm just curious and excited about any ways to demystify the NixOS build process and decouple it somewhat from `<nixpkgs/nixos>` / `<nixos-config>` assumptions / implementation details in `nixos-rebuild`.
