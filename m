From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*: Don't remove shell scripts, they are invoked by JetBrains Gateway
Date: Mon, 16 Jun 2025 03:52:28 +0000
Message-ID: <409655.c2975022534@nixpkgs.nixlore.dev>
In-Reply-To: <409655@nixpkgs.nixlore.dev>
References: <409655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409655#issuecomment-2975022534
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After [updating my lockfile](https://github.com/MattSturgeon/nix-config/pull/62), I get the following error when using `addPlugins`:
> 
> ```
> error: output '/nix/store/8n1swxynr169skvvb7ha1ns31sfazxgb-idea-community-with-plugins-2025.1.1.1' is not allowed to refer to the following paths:
>          /nix/store/6sq5z51k9s162y45pnafqnwmbh2dccm9-idea-community-2025.1.1.1
> ```
> 
> I've bisected between d3d2d80a2191a73d1e86456a751b83aa13085d7d (good) and c67bae8cd24f6ff98fedabbd6cca51d3f5848a6d (bad), and the first bad commit was de09e1f75bce0a3d067531b7a60f5daa5f746c3d from this PR.
> 
> **MRE:**
> 
> ```nix
> {
>   pkgs ? import ./. {}
> }:
> pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community-bin [
>   "ideavim"
> ]
> ```
> 
> ```sh
> nix-build --expr '{ pkgs ? import ./. {} }: with pkgs.jetbrains; plugins.addPlugins idea-community-bin [ "ideavim" ]'
> ```
> 
> 
> I can reproduce this with `idea-community-bin` and also `idea-community-src`.
> 
> 
> 

That's interesting. I'll try to take a look later today. Can you maybe open an issue about this (and assign to me if you can?)
