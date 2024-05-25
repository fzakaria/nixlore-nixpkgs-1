From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 17:52:16 +0000
Message-ID: <314652.rc1614790962@nixpkgs.nixlore.dev>
In-Reply-To: <314652.r2079093920@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.r2079093920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1614790962
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/srec/default.nix b/pkgs/development/embedded/srec/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, clangStdenv, fetchFromGitHub }:
> +clangStdenv.mkDerivation rec {
> +  name = "srec-${version}";
> +  version = "2015-03-06";

```suggestion
let
  name = "srec";
  version = "0-unstable-2015-03-06";
in
clangStdenv.mkDerivation {
  inherit pname version;
```
Using `rec` is discouraged, please take look at: https://nix.dev/guides/best-practices#recursive-attribute-set-rec

Also:
https://github.com/NixOS/nixpkgs/blob/3e280884c0b0e8222ec6b05a99db01505964e1c3/pkgs/README.md?plain=1#L357
