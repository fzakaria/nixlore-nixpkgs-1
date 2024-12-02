From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 17:45:43 +0000
Message-ID: <361114.rc1866319508@nixpkgs.nixlore.dev>
In-Reply-To: <361114.rc1866119149@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.rc1866119149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866319508
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +    mkdir -p ./${link.dst or ""};
> +    lndir -silent ${link.src} "./${link.dst or ""}"
> +  '';
> +in
> +writeShellApplication (
> +  args'
> +  // {
> +    runtimeInputs = runtimeInputs ++ [ xorg.lndir ];

`writeShellApplication` does not like this

```console
error:
       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'writeShellApplication' called with unexpected argument 'lndir'
       at /home/leah/coding/nixpkgs/pkgs/build-support/trivial-builders/default.nix:194:5:
          193|   writeShellApplication =
          194|     {
             |     ^
          195|       /*
```
