From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sat, 18 Oct 2025 17:19:32 +0000
Message-ID: <421125.c3418675142@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3418675142
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke nixpkgs-review on aarch64-linux with a thunderbird-bin error, because on aarch64-linux there's no thunderbird-bin, so thunderbird-bin.src errors. I think nixpkgs-review tries to grab the full meta which then errors because meta now depends on src.
> 
> Yes this really is the only package that has this problem. To reproduce: `nix eval --json -f /path/to/nixpkgs --argstr system aarch64-linux thunderbird-bin.meta`
> 
> How should we fix this?
> 
> cc @lovesegfault

thunderbird-bin is not supported on aarch64-linux, is this really a problem? Will check anyhow

```
nix-repl> legacyPackages.aarch64-linux.thunderbird-bin.meta.identifiers
error:
       … while evaluating the attribute 'aarch64-linux.thunderbird-bin.meta.identifiers'
         at /nix/store/3k2h4x5hgfgia2fmc6lky178jghrqq06-source/pkgs/stdenv/generic/check-meta.nix:675:7:
          674|
          675|       identifiers =
             |       ^
          676|         let

       … in the left operand of the update (//) operator
         at /nix/store/3k2h4x5hgfgia2fmc6lky178jghrqq06-source/pkgs/stdenv/generic/check-meta.nix:761:9:
          760|         v1
          761|         // {
             |         ^
          762|           inherit v1 purlParts;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'aarch64-linux' missing
       at /nix/store/3k2h4x5hgfgia2fmc6lky178jghrqq06-source/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:40:10:
           39|
           40|   arch = mozillaPlatforms.${stdenv.hostPlatform.system};
             |          ^
           41|
```
https://github.com/NixOS/nixpkgs/blob/d81b27c25433eb6d72d782d7a178bb86c0d2ba97/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix#L76
https://github.com/NixOS/nixpkgs/blob/d81b27c25433eb6d72d782d7a178bb86c0d2ba97/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix#L40-L46
