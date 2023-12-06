From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enscript: use system getopt for all builds; fix darwin
Date: Wed, 06 Dec 2023 21:07:29 +0000
Message-ID: <271830.rc1417978890@nixpkgs.nixlore.dev>
In-Reply-To: <271830.patch.34cfc9e26125@nixpkgs.nixlore.dev>
References: <271830@nixpkgs.nixlore.dev> <271830.patch.34cfc9e26125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271830#discussion_r1417978890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/enscript/default.nix b/pkgs/tools/text/enscript/default.nix
> @@ -9,7 +9,13 @@ stdenv.mkDerivation rec {
> [...]
> -  preBuild =
> +  patches = [
> +    # fix compile failure on macos. use system getopt like linux
> +    # https://savannah.gnu.org/bugs/?64307
> +    ./0001-use-system-getopt.patch
> +  ];
> +
> +  postPatch =

```suggestion
  postPatch = ''
```
That should be one line up
