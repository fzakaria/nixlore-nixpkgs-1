From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTests: handleTest -> runTest, batch 2
Date: Fri, 04 Jul 2025 12:08:02 +0000
Message-ID: <414711.rc2185195515@nixpkgs.nixlore.dev>
In-Reply-To: <414711.patch.503a6ed79d37@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev> <414711.patch.503a6ed79d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711#discussion_r2185195515
X-GitHub-Login: qbisi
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

What's the concern to favour getPackage over testPackage. 
Do we need to override nixosTests.cassandra_4?
Maybe we can use cassandra_4 directly without passing it as an argument. Or respect the original form testPackage.
