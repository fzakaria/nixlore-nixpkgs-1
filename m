From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 08:22:48 +0000
Message-ID: <336137.rc1724642563@nixpkgs.nixlore.dev>
In-Reply-To: <336137.rc1724164376@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.rc1724164376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724642563
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/update.py b/pkgs/applications/editors/kakoune/plugins/update.py
> @@ -21,30 +21,40 @@
>  )
>  import pluginupdate
> 
> -GET_PLUGINS = f"""(with import <localpkgs> {{}};
> +GET_PLUGINS = f"""with import <localpkgs> {{ }};

Yes, if you run
```bash
cd pkgs/applications/editors/kakoune/plugins
nix-shell update-shell.nix
python update.py
```
It outputs (on master and here is the same error)
```nix
error:
       … <borked>

         at «none»:0: (source not available)

       … from call site

         at «string»:1:6:

            1| with import <localpkgs> { };
             |      ^
            2| let

       error: function 'anonymous lambda' called without required argument 'kakouneUtils'

       at /home/perchun/dev/nixpkgs/pkgs/applications/editors/kakoune/plugins/default.nix:1:1:

            1| { callPackage, config, kakouneUtils, lib }:
             | ^
            2|
```
