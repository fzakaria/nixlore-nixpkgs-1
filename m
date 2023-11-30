From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb-bin: add cockroach symlink
Date: Thu, 30 Nov 2023 11:04:11 +0000
Message-ID: <270381.rc1410511103@nixpkgs.nixlore.dev>
In-Reply-To: <270381.patch.bb205797cde5@nixpkgs.nixlore.dev>
References: <270381@nixpkgs.nixlore.dev> <270381.patch.bb205797cde5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270381#discussion_r1410511103
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
> @@ -32,6 +32,10 @@ buildFHSEnv {
>  
>    runScript = "${src}/cockroach";
>  
> +  extraInstallCommands = ''
> +    cp -P $out/bin/cockroachdb $out/bin/cockroach

```suggestion
    ln -s $out/bin/cockroachdb $out/bin/cockroach
```
