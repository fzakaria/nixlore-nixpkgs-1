From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandraTestHook: init
Date: Sun, 06 Jul 2025 12:14:32 +0000
Message-ID: <395157.rc2188225038@nixpkgs.nixlore.dev>
In-Reply-To: <395157.patch.144d770e5cd6@nixpkgs.nixlore.dev>
References: <395157@nixpkgs.nixlore.dev> <395157.patch.144d770e5cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395157#discussion_r2188225038
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cassandraTestHook/package.nix b/pkgs/by-name/ca/cassandraTestHook/package.nix
> @@ -0,0 +1,13 @@
> [...]
> +}:
> +
> +makeSetupHook {
> +  name = "cassandra-test-hook";
> +  passthru.tests = {
> +    simple = callPackage ./test.nix { };
> +  };
> +  meta.broken = stdenv.hostPlatform.isDarwin;

Could you provide the reason in a comment?
