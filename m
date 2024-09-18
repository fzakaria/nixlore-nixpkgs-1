From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-meta: update to 0.4.0
Date: Wed, 18 Sep 2024 18:05:04 +0000
Message-ID: <342374.c2359102334@nixpkgs.nixlore.dev>
In-Reply-To: <342374@nixpkgs.nixlore.dev>
References: <342374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342374#issuecomment-2359102334
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you testing/building it? If you're doing `nix-build/nix build/nix shell`, etc. then you could do something like `NIXPKGS_ALLOW_INSECURE=1`, if however you've patched your nixpkgs and is building with this commit in, then it seems like what you added is fine. But needs more information.

Thank you for the follow-up! I should have provided more context: I am running mautrix-meta as a system service on a flake-based system. Thus, I can't (or at least don't know how to) do a temporary 'nix shell' since I need it to run as a nixos service.

In flake.nix, I have:

```
inputs = {
    mautrixmeta.url = "github:Rutherther/nixpkgs/mautrix-meta/update";
    ...

outputs = { ..., mautrixmeta }:
    let
      overlays = final: prev: {
        inherit (mautrixmeta.legacyPackages.${prev.system}) mautrix-meta;
      };
      ...
```

And then in the system service configuration:

```
{
  nixpkgs.config.permittedInsecurePackages = [ "olm-3.2.16" ];

  services.mautrix-meta.instances.messenger = {
    enable = true;
    ...
```

Then I run sudo nixos-rebuild build --flake .#$HOST and get the error message.
