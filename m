From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Wed, 04 Sep 2024 10:02:16 +0000
Message-ID: <339057.rc1743439142@nixpkgs.nixlore.dev>
In-Reply-To: <339057.rc1743401346@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.rc1743401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1743439142
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

Actually @kirillrdy is kinda right. Right now I have this in my overlay:
```
(final:prev: {
  gopls = prev.gopls.override { buildGoModule = prev.buildGo123Module; };
})
```
If this got into unstable, then my override will not work anymore. But I also think that if it's done in `all-packages.nix`, it will be hard to find out which go version is being used because `all-packages.nix` is so hard to look at in browser because of the file size.
