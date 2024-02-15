From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Thu, 15 Feb 2024 08:34:54 +0000
Message-ID: <287497.rc1490614377@nixpkgs.nixlore.dev>
In-Reply-To: <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1490614377
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  patches = [
> +    # Maybe fix build on Darwin
> +    # Remove when version > 1.2.2.1
> +    (fetchpatch {
> +      url = "https://gitlab.com/dev-nis/nis-one-click-backup-qt/-/commit/314607eadfd3588d0b7082e9692f03fd8262f907.patch";
> +      hash = "";
> +    })
> +  ];

Move this between `src` and `nativeBuildInputs`, there's a certain order that's common for these.

```suggestion
```
