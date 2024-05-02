From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Thu, 02 May 2024 15:08:56 +0000
Message-ID: <286140.c2090770451@nixpkgs.nixlore.dev>
In-Reply-To: <286140@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#issuecomment-2090770451
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use this function to generate the host ID from the machine ID:
```nix
# From https://www.freedesktop.org/software/systemd/man/machine-id.html:
# "[The machine] ID uniquely identifies the host.
# It should be considered "confidential", and must not be exposed
# in untrusted environments, in particular on the network.
# If a stable unique identifier that is tied to the machine
# is needed for some application, the machine ID
# or any part of it must not be used directly.
# Instead the machine ID should be hashed with
# a cryptographic, keyed hash function, using a fixed,
# application-specific key. That way the ID will be properly unique,
# and derived in a constant way from the machine ID but there will
# be no way to retrieve the original machine ID
# from the application-specific one."

hashMachineIdToHostId = machineId: let
  # Application ID generated with systemd-id128 -p new
  ourApplicationId = "91858ebfe4d0437e8f06b3a9e20b914d";
  hash = builtins.hashString "sha256" "${ourApplicationId} ${machineId}";
in lib.substring 0 8 hash;
```
Then use it like this (not tested):
```nix
default = if config.networking.machineId != null then hashMachineIdToHostId config.networking.machineId else null;
```
