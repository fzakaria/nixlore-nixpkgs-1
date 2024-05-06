From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: ReadWriteDirectories -> ReadWritePaths
Date: Mon, 06 May 2024 18:12:42 +0000
Message-ID: <309424.rc1591383735@nixpkgs.nixlore.dev>
In-Reply-To: <309424.patch.9d7a729277d7@nixpkgs.nixlore.dev>
References: <309424@nixpkgs.nixlore.dev> <309424.patch.9d7a729277d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309424#discussion_r1591383735
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -108,6 +108,9 @@ in
>            Environment = "HOME=%S/step-ca";
>            WorkingDirectory = ""; # override upstream
>            ReadWriteDirectories = ""; # override upstream
> +          # systemd renamed the above to `ReadWritePaths`, but upstream
> +          # still uses `ReadWriteDirectories`, and it is unclear if the
> +          # override works when the alias is used.

```suggestion
          ReadWritePaths = ""; # override upstream
```

systemd handles aliases properly.

This works as expected.

You can confirm this interactively in the NixOS VM test using `systemctl cat step-ca` and `systemctl show step-ca --all`.
