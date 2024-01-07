From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Sun, 07 Jan 2024 13:35:29 +0000
Message-ID: <271885.rc1444007564@nixpkgs.nixlore.dev>
In-Reply-To: <271885.patch.8c335258bdb9@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.patch.8c335258bdb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1444007564
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/ldap.nix b/pkgs/by-name/au/authentik/ldap.nix
> @@ -0,0 +1,12 @@
> [...]
> +  inherit (authentik) version src meta;
> +
> +  vendorHash = "sha256-8F9emmQmbe7R+xtGrjV5ht0adGasU6WAvLa8Wxr+j8M=";
> +
> +  CGO_ENABLED = 0;
> +
> +  subPackages = [ "cmd/ldap" ];
> +}

```suggestion

  meta = authentik.meta // {
    mainProgram = "ldap";
  };
}
```
