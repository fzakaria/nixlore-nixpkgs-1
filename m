From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Tue, 10 Sep 2024 23:23:41 +0000
Message-ID: <336609.rc1752928521@nixpkgs.nixlore.dev>
In-Reply-To: <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev> <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#discussion_r1752928521
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1512,16 +1600,28 @@ in
>            Did you forget to set `services.openssh.enable` ?
>          '';
>        }
> +      {
> +        assertion = with config.security.pam.rssh;
> +          enable -> (authorizedKeysFile != null || authorizedKeysCommand != null);
> +        message = ''
> +          security.pam.rssh.enable requires either security.pam.rssh.authorizedKeysFiles or

```suggestion
          security.pam.rssh.enable requires either security.pam.rssh.authorizedKeysFile or
```
