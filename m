From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Thu, 02 May 2024 23:47:41 +0000
Message-ID: <286140.rc1588534512@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1588534512
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -604,6 +604,7 @@ in {
>    networking.scripted = handleTest ./networking/networkd-and-scripted.nix { networkd = false; };
>    networking.networkd = handleTest ./networking/networkd-and-scripted.nix { networkd = true; };
>    networking.networkmanager = handleTest ./networking/networkmanager.nix {};
> +  networking.machineid = handleTest ./networking/machineid.nix {};

```suggestion
  networking.machineid = handleTest ./machineid.nix {};
```
if you don't mind I think we should move it outside of "the" networking directory.
The intention behind the directory was to not pollute the top-level with files specific to the three tests above, e.g. `router.nix`. I guess the naming might be a bit of, and can do a pr to rename the folder to something like "networking-configuration-managers"
