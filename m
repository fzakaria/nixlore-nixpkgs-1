From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 25 Mar 2025 11:09:09 +0000
Message-ID: <370444.rc2011861390@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1931392973@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1931392973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2011861390
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -621,6 +621,21 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    vars.generators.syncthing = {

Hope I am not misreading your question, but the pem files are seemingly simply used to set conventional nixos options such as on [line 639-641](https://github.com/NixOS/nixpkgs/pull/370444/files#diff-fd4c91fd302760b673b3e9b6c8d3474f0ae371005b6be1baff552d0aa7ffe223R639-R641) in this example.

The device id in `syncthing.pub` does not seem to be used in the example, but only stored. Presumably for outside use just as scripted setups of other devices to sync with.
