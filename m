From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Fri, 20 Oct 2023 18:11:40 +0000
Message-ID: <262347.rc1367354209@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367354209
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,251 @@
> [...]
> +        default = false;
> +        description = lib.mdDoc ''
> +          This option enables incusd, a daemon that manages
> +          containers. Users in the "incus-admin" group can interact with
> +          the daemon (e.g. to start or stop containers) using the
> +          {command}`incus` command line tool, among others.
> +        '';
> +      };

```suggestion
      enable = lib.mkEnableOption (lib.mdDoc ''
        incusd, a daemon that manages containers.
      
        Users in the "incus-admin" group can interact with
        the daemon (e.g. to start or stop containers) using the
        {command}`incus` command line tool, among others.
      '');
```
