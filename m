From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 10:55:51 +0000
Message-ID: <316934.rc1627513589@nixpkgs.nixlore.dev>
In-Reply-To: <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev> <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#discussion_r1627513589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -417,36 +417,13 @@ in
>              };
>              KexAlgorithms = mkOption {
>                type = types.nullOr (types.listOf types.str);
> -              default = [
> -                "sntrup761x25519-sha512@openssh.com"
> -                "curve25519-sha256"
> -                "curve25519-sha256@libssh.org"
> -                "diffie-hellman-group-exchange-sha256"

The new ones are

```
sntrup761x25519-sha512@openssh.com,
curve25519-sha256,curve25519-sha256@libssh.org,
ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,
diffie-hellman-group-exchange-sha256,
diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,
diffie-hellman-group14-sha256
```

https://github.com/openssh/openssh-portable/blob/V_9_7_P1/sshd_config.5#L1053C1-L1058C30
