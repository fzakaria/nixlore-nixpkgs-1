From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Wed, 27 Mar 2024 13:20:05 +0000
Message-ID: <286140.rc1541094658@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1541094658
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -541,6 +544,28 @@ in
>        '';
>      };
>  
> +    networking.machineId = mkOption {
> +      default = null;
> +      example = "b23d9f80c4494c00b632f2f6448aaa72";

```suggestion
      example = "00000000000000000000000000000000";
```
Let's make it very obvious to see when the example was used by using the value the docs say is forbidden (and checking that in an assertion). Otherwise people will just copy the example and call it a day.
