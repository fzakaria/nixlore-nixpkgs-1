From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 15 Jan 2024 21:59:11 +0000
Message-ID: <280592.rc1452766013@nixpkgs.nixlore.dev>
In-Reply-To: <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1452766013
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -349,25 +356,100 @@ rec {
> [...]
> -    writeTextFile {
> -      inherit name meta;
> +    let
> +      runtimeShell' = runtimeShell;
> +    in
> +    {
> +      /* The name of the script to write.
> +

```suggestion
      /*
        The name of the script to write.

```

This would make comments easier to edit IMO. Combined with one [sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#documentation-conventions) one could move whole sentences around without hassle.
