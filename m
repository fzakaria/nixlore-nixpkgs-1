From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Thu, 14 Mar 2024 18:59:13 +0000
Message-ID: <286140.rc1525362323@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1525362323
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -541,6 +544,25 @@ in
>        '';
>      };
>  
> +    networking.machineId = mkOption {
> +      default = null;
> +      example = "b23d9f80c4494c00b632f2f6448aaa72";
> +      type = types.nullOr types.str;

```suggestion
      type = types.nullOr (types.strMatching "[[:xdigit:]]{32}");
```

This allows only 32-character hex strings, i.e. correctly formatted16-byte machine-ids. Maybe nicer than allowing any string, to avoid mistakes.
