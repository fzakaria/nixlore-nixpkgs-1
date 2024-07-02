From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pass: add tail extension
Date: Tue, 02 Jul 2024 12:46:00 +0000
Message-ID: <322735.rc1662453060@nixpkgs.nixlore.dev>
In-Reply-To: <322735.rc1661921713@nixpkgs.nixlore.dev>
References: <322735@nixpkgs.nixlore.dev> <322735.rc1661921713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322735#discussion_r1662453060
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  buildInputs = [ ];
> +
> +  dontBuild = true;
> +
> +  installFlags = [
> +    "PREFIX=$(out)"

It shows the error that it can't find /usr (of course, the Makefile searchs for it if PREFIX isn't defined (https://github.com/palortoff/pass-extension-tail/blob/master/Makefile#L1))

```
       > Running phase: installPhase
       > install flags: SHELL=/nix/store/agkxax48k35wdmkhmmija2i2sxg8i7ny-bash-5.2p26/bin/bash BASHCOMPDIR=\$\(out\)/share/bash-completion/completions install
       > install: cannot create directory '/usr': Permission denied
```
