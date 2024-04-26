From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove all empty lambda formals
Date: Fri, 26 Apr 2024 11:40:25 +0000
Message-ID: <306955.c2079220529@nixpkgs.nixlore.dev>
In-Reply-To: <306955@nixpkgs.nixlore.dev>
References: <306955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306955#issuecomment-2079220529
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does [not correspond to the official standard formatting](https://github.com/NixOS/nixfmt/blob/master/standard.md#function-declaration), so we shouldn't do this

As per my understanding it says the comma should be placed at the front of the list, not the ending?

This is the example proposed in the RFC:
```nix
args@{
  some,
  argument,
  default ? value,
  ...
}:
```
I'm trying to automatically remove:
```nix
{
  lib,
  fetchFromGitHub,
  rustPlatform,
  pkg-config,
  openssl, # <--- this comma
}:

expr
```
