From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb-bin: add cockroach symlink
Date: Thu, 30 Nov 2023 15:12:29 +0000
Message-ID: <270381.rc1410821197@nixpkgs.nixlore.dev>
In-Reply-To: <270381.rc1410511103@nixpkgs.nixlore.dev>
References: <270381@nixpkgs.nixlore.dev> <270381.rc1410511103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270381#discussion_r1410821197
X-GitHub-Login: neosimsim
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

I also thought since `cockroachdb` already is a symlink that `cp` whould make more sense here

```
$ ls -l result/bin/
total 8
lrwxrwxrwx 1 root root 68  1. Jan 1970  cockroach -> /nix/store/cc5wh2wnh36fi6yh5impcffn67jgq3qk-cockroachdb-23.1.7-bwrap
lrwxrwxrwx 1 root root 68  1. Jan 1970  cockroachdb -> /nix/store/cc5wh2wnh36fi6yh5impcffn67jgq3qk-cockroachdb-23.1.7-bwrap
```
