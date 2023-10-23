From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] net-news-wire: init at 6.1.4
Date: Mon, 23 Oct 2023 23:52:37 +0000
Message-ID: <262904.rc1369405118@nixpkgs.nixlore.dev>
In-Reply-To: <262904.r1693723418@nixpkgs.nixlore.dev>
References: <262904@nixpkgs.nixlore.dev> <262904.r1693723418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262904#discussion_r1369405118
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/NetNewsWire/default.nix b/pkgs/applications/networking/feedreaders/NetNewsWire/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {

Let's use `stdenvNoCC` since it doesn't seem to be building anything.

The formatting change is optional, but it helps reviewers read diffs in the future.

```suggestion
{
  lib
, stdenvNoCC
, fetchzip
}:

stdenvNoCC.mkDerivation rec {
```
