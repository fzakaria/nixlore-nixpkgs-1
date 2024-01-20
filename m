From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svndumpsanitizer: init at 2.0.7
Date: Sat, 20 Jan 2024 20:14:17 +0000
Message-ID: <282398.rc1460646208@nixpkgs.nixlore.dev>
In-Reply-To: <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
References: <282398@nixpkgs.nixlore.dev> <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282398#discussion_r1460646208
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svndumpsanitizer/package.nix b/pkgs/by-name/sv/svndumpsanitizer/package.nix
> @@ -0,0 +1,26 @@
> +{lib, gccStdenv, fetchFromGitHub }:
> +
> +gccStdenv.mkDerivation rec {
> +  pname = "svndumpsanitizer";
> +  version = "2.0.7";
> +  src = fetchFromGitHub {
> +    owner = "dsuni";
> +    repo = pname;

The name of the repo and the name of the package is not necessarily connected.

```suggestion
gccStdenv.mkDerivation {
  pname = "svndumpsanitizer";
  version = "2.0.7";
  src = fetchFromGitHub {
    owner = "dsuni";
    repo = "svndumpsanitizer";
```
