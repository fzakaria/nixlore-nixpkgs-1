From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: fix update-deps.sh to use Nix bash
Date: Mon, 29 Jul 2024 19:15:24 +0000
Message-ID: <329272.rc1695744446@nixpkgs.nixlore.dev>
In-Reply-To: <329272.patch.5c354f19ea79@nixpkgs.nixlore.dev>
References: <329272@nixpkgs.nixlore.dev> <329272.patch.5c354f19ea79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329272#discussion_r1695744446
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix b/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix
> @@ -48,6 +48,8 @@ buildGhidraExtension {
>    buildInputs = [
>      zlib
>    ];
> +  gradleBuildTask = "assemble";
> +  doCheck = true;

```suggestion
```

This will be enough to fix everything. There's no test task here, so just `assemble` is enough.

See also: https://github.com/NationalSecurityAgency/ghidra/blob/dfe5fb992d53540ce4b93e849e0ef50307309705/GPL/GnuDisassembler/buildGdis.gradle#L5
