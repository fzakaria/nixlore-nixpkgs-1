From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Sat, 07 Sep 2024 19:46:34 +0000
Message-ID: <339057.rc1748934395@nixpkgs.nixlore.dev>
In-Reply-To: <339057.rc1743401346@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.rc1743401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1748934395
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

What about something like that?

```suggestion
{ buildGo123Module
, fetchFromGitHub
, lib
, installShellFiles
, builder ? buildGo123Module
}:
```

and then users can override `builder` (or whatever we decide to name it) without worrying about it being renamed and everything remain in this file:

```nix
(final:prev: {
  golangci-lint = prev.golangci-lint.override { builder = prev.buildGo124Module; };
})
```
