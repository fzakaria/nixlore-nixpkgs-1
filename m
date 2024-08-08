From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-mux-ctrl: add shell completions
Date: Thu, 08 Aug 2024 03:24:38 +0000
Message-ID: <333120.rc1708514131@nixpkgs.nixlore.dev>
In-Reply-To: <333120.rc1708462814@nixpkgs.nixlore.dev>
References: <333120@nixpkgs.nixlore.dev> <333120.rc1708462814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333120#discussion_r1708514131
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sd-mux-ctrl/default.nix b/pkgs/tools/misc/sd-mux-ctrl/default.nix
> @@ -10,19 +10,21 @@ stdenv.mkDerivation rec {
> [...]
>      install -D -m 644 ../doc/man/sd-mux-ctrl.1 $out/share/man/man1/sd-mux-ctrl.1
> +    installShellCompletion --cmd sd-mux-ctrl \
> +      --bash ../etc/bash_completion.d/sd-mux-ctrl
>    '';
>  
>    meta = with lib; {
>      description = "Tool for controlling multiple sd-mux devices";
>      homepage = "https://wiki.tizen.org/SD_MUX";

I can confirm what you're seeing. I was looking at the wrong place, apologies.

The url for the `src` is a different subdomain: https://git.tizen.org/cgit/tools/testlab/sd-mux and that's resolving:

```
$ dig git.tizen.org +short
13.124.121.107
```

We can move `homepage` over to that since theres a web page at that address
