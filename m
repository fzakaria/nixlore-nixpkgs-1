From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Thu, 12 Sep 2024 23:18:25 +0000
Message-ID: <336609.rc1757704281@nixpkgs.nixlore.dev>
In-Reply-To: <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev> <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#discussion_r1757704281
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1068,6 +1082,57 @@ in
>        };
>      };
>  
> +    security.pam.rssh = {
> +      enable = lib.mkEnableOption ''
> +        authenticating using a signature performed by the ssh-agent.
> +      '';

nit: Currently, this renders weirdly in `man configuration.nix`:

```
       security.pam.rssh.enable
           Whether to enable authenticating using a signature performed by the ssh-agent. .
```

```suggestion
      enable = lib.mkEnableOption "authenticating using a signature performed by the ssh-agent";
```
