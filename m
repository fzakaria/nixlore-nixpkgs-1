From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rt: 5.0.3 -> 5.0.5
Date: Fri, 20 Oct 2023 15:09:20 +0000
Message-ID: <262283.rc1367123922@nixpkgs.nixlore.dev>
In-Reply-To: <262283.patch.b902b13796c1@nixpkgs.nixlore.dev>
References: <262283@nixpkgs.nixlore.dev> <262283.patch.b902b13796c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262283#discussion_r1367123922
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10732,7 +10732,29 @@ with self; {
> [...]
> +
> +    # XXX: It'd be nicer if `GraphViz.pm' could record the path to graphviz.
> +    buildInputs = [ pkgs.graphviz TestPod Moo IPCRun3 TypeTiny TestSnapshot Graph ];
> +    propagatedBuildInputs = [ FileWhich IPCRun ParseRecDescent XMLTwig XMLXPath DataSectionSimple ];
> +
> +    # needed for fontconfig tests
> +    HOME = "/build";
> +    FONTCONFIG_PATH = "${lib.getOut pkgs.fontconfig}/etc/fonts";

Maybe this should be 

```suggestion
    FONTCONFIG_PATH = "${pkgs.fontconfig.out}/etc/fonts";
```
