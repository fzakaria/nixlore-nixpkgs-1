From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taterclient-ddnet: init at 8.6.0
Date: Sun, 13 Oct 2024 12:38:00 +0000
Message-ID: <346206.rc1798308687@nixpkgs.nixlore.dev>
In-Reply-To: <346206.patch.d455bca0cd83@nixpkgs.nixlore.dev>
References: <346206@nixpkgs.nixlore.dev> <346206.patch.d455bca0cd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346206#discussion_r1798308687
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  ddnet,
> +  fetchFromGitHub,
> +}:
> +let
> +  clientExecutable = "TaterClient-DDNet";
> +in
> +ddnet.overrideAttrs (

It's usually discouraged to override packages like this within Nixpkgs, as this could lead to infinite recursions with an overlay like this:

```nix
final: prev: {
  ddnet = final.taterclient-ddnet;
}
```
