From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kdeconnect-kde: hardcode sshfs path
Date: Mon, 13 May 2024 13:16:50 +0000
Message-ID: <311269.rc1598461673@nixpkgs.nixlore.dev>
In-Reply-To: <311269.patch.569248159057@nixpkgs.nixlore.dev>
References: <311269@nixpkgs.nixlore.dev> <311269.patch.569248159057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311269#discussion_r1598461673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
> @@ -11,6 +14,22 @@
> [...]
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./hardcode-sshfs-path.patch;
> +      sshfs = lib.getExe sshfs;
> +    })
> +    # our sshfs is too new to know what those are, so it explodes
> +    # FIXME: upstream?

```suggestion
    # our openssh is too new to no longer compile with those by default, so it explodes
    # FIXME: upstream?
```
