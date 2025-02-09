From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Sun, 09 Feb 2025 12:32:15 +0000
Message-ID: <379091.rc1948080697@nixpkgs.nixlore.dev>
In-Reply-To: <379091.patch.a88d2a5c5493@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev> <379091.patch.a88d2a5c5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#discussion_r1948080697
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
> @@ -17,15 +17,16 @@
> [...]
>  {
>    foundationdb73 = cmakeBuild {
> -    version = "7.3.42";
> -    hash = "sha256-jQcm+HLai5da2pZZ7iLdN6fpQZxf5+/kkfv9OSXQ57c=";
> +    version = "7.3.58";
> +    hash = "sha256-hutz65sm3D08lxc2XgfQf6+b+IAV1I27lxBAE7V5ORo=";
>      boost = boost186;
>      ssl = openssl;

We could also add 

```
  passthru = {
    tests.foundationdb = nixosTests.foundationdb;
  };
```
