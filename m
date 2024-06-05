From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 10:56:38 +0000
Message-ID: <316934.rc1627515382@nixpkgs.nixlore.dev>
In-Reply-To: <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev> <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#discussion_r1627515382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -457,22 +434,8 @@ in
> [...]
>                type = types.nullOr (types.listOf types.str);
> -              default = [
> -                "chacha20-poly1305@openssh.com"
> -                "aes256-gcm@openssh.com"
> -                "aes128-gcm@openssh.com"
> -                "aes256-ctr"
> -                "aes192-ctr"
> -                "aes128-ctr"

https://github.com/openssh/openssh-portable/blob/V_9_7_P1/sshd_config.5#L578-L580

```
chacha20-poly1305@openssh.com,
aes128-ctr,aes192-ctr,aes256-ctr,
aes128-gcm@openssh.com,aes256-gcm@openssh.com
```
