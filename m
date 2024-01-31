From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Wed, 31 Jan 2024 10:05:01 +0000
Message-ID: <285223.rc1472587839@nixpkgs.nixlore.dev>
In-Reply-To: <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1472587839
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
> +  name = "env-helpers";
> +  tag = "latest";
>  
> -  fakeRootCommands = ''
> -    ${pkgs.dockerTools.shadowSetup}
> -  '';
> -  enableFakechroot = true;
> +  contents = [

Not sure that we should recommend this. `contents` has too much implicit behavior for my taste at least.
By making the choice of merging logic explicit, we inform the reader (and our readers' code's readers) of the implementation choice, which they may well have to change.
`symlinkJoin` and `buildEnv` are quite different.
