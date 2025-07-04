From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTests: handleTest -> runTest, batch 2
Date: Fri, 04 Jul 2025 12:30:32 +0000
Message-ID: <414711.rc2185246514@nixpkgs.nixlore.dev>
In-Reply-To: <414711.rc2185195515@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev> <414711.rc2185195515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711#discussion_r2185246514
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -290,7 +290,10 @@ in
>    calibre-server = import ./calibre-server.nix { inherit pkgs runTest; };
>    canaille = runTest ./canaille.nix;
>    castopod = runTest ./castopod.nix;
> -  cassandra_4 = handleTest ./cassandra.nix { testPackage = pkgs.cassandra_4; };
> +  cassandra_4 = runTest {
> +    imports = [ ./cassandra.nix ];
> +    _module.args.getPackage = pkgs: pkgs.cassandra_4;

> What's the concern to favour getPackage over testPackage.

This is because it's adapted from https://github.com/NixOS/nixpkgs/issues/386873. Also this name suggests that it's not a package, but a function that picks one.  We need this because the package should be from the node's pkgs instead of hostPkgs.

> Do we need to override nixosTests.cassandra_4?

Actually no, this part was probably written back in the time where we have cassandra_3_11 so the tests defaults to that but we run against cassandra_4.  Now cassandra_3_11 [has been removed](https://github.com/NixOS/nixpkgs/blob/2efd012b397917d786a5c04c870b3b21be540c27/doc/release-notes/rl-2505.section.md?plain=1#L167), I'll modify so that we follow the spirit: override with cassandra and defaults to cassandra_4.
