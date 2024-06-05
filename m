From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 10:56:16 +0000
Message-ID: <316934.rc1627514601@nixpkgs.nixlore.dev>
In-Reply-To: <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev> <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#discussion_r1627514601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -417,36 +417,13 @@ in
> [...]
> +              description = "Allowed key exchange algorithms. null will use upstream's defaults.";
>              };
>              Macs = mkOption {
>                type = types.nullOr (types.listOf types.str);
> -              default = [
> -                "hmac-sha2-512-etm@openssh.com"
> -                "hmac-sha2-256-etm@openssh.com"
> -                "umac-128-etm@openssh.com"

```
umac-64-etm@openssh.com,umac-128-etm@openssh.com,
hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com,
hmac-sha1-etm@openssh.com,
umac-64@openssh.com,umac-128@openssh.com,
hmac-sha2-256,hmac-sha2-512,hmac-sha1
```

https://github.com/openssh/openssh-portable/blob/V_9_7_P1/sshd_config.5#L1206-L1210
