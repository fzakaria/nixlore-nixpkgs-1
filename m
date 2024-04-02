From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: disable support for DSA keys by default
Date: Tue, 02 Apr 2024 23:00:48 +0000
Message-ID: <300716.rc1548722851@nixpkgs.nixlore.dev>
In-Reply-To: <300716.patch.6ee4b8c8bf81@nixpkgs.nixlore.dev>
References: <300716@nixpkgs.nixlore.dev> <300716.patch.6ee4b8c8bf81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300716#discussion_r1548722851
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -201,6 +201,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    "mysecret"` becomes `services.aria2.rpcSecretFile = "/path/to/secret_file"`
>    where the file `secret_file` contains the string `mysecret`.
>  
> +- `openssh`, `openssh_hpn` and `openssh_gssapi` are now compiled without support for the DSA signature algorithm as it is being deprecated upstream. Users still relying on DSA keys should consider upgrading
> +  to another signature algorithm. It is however possible, for the time being, to restore the DSA keys support using `overrideAttrs` to set `dsaKeysSupport = true`.

```suggestion
  to another signature algorithm. It is however possible, for the time being, to restore the DSA keys support using `override` to set `dsaKeysSupport = true`.
```
