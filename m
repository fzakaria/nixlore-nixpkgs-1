From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: fix update-deps.sh to use Nix bash
Date: Mon, 29 Jul 2024 10:15:44 +0000
Message-ID: <329272.rc1694966822@nixpkgs.nixlore.dev>
In-Reply-To: <329272.patch.5c354f19ea79@nixpkgs.nixlore.dev>
References: <329272@nixpkgs.nixlore.dev> <329272.patch.5c354f19ea79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329272#discussion_r1694966822
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix b/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix
> @@ -48,6 +48,7 @@ buildGhidraExtension {
>    buildInputs = [
>      zlib
>    ];
> +  gradleBuildTask = "build";

```suggestion
  gradleBuildTask = "assemble";
  doCheck = true;
```
