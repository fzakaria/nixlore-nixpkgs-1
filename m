From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 09:56:16 +0000
Message-ID: <418255.rc2235654487@nixpkgs.nixlore.dev>
In-Reply-To: <418255.patch.868e7c10b9b4@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.patch.868e7c10b9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2235654487
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -3,96 +3,117 @@
> [...]
>      db4
> +    libeconf
>      libxcrypt
>    ]
> -  ++ lib.optional stdenv.buildPlatform.isLinux audit;
> +  ++ lib.optionals stdenv.buildPlatform.isLinux [
> +    audit
> +    systemdMinimal

```suggestion
    systemdLibs
```

we prefer `systemdLibs` in these cases. Unless `pam` also depends on binaries in `systemd`
