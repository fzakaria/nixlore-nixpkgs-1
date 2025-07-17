From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Thu, 17 Jul 2025 19:02:26 +0000
Message-ID: <395534.rc2214077060@nixpkgs.nixlore.dev>
In-Reply-To: <395534.patch.516785e5eeee@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.patch.516785e5eeee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2214077060
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "unofficial-homestuck-collection";
> +  version = "2.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "GiovanH";
> +    repo = "unofficial-homestuck-collection";
> +    rev = "v${version}";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "unofficial-homestuck-collection";
  version = "2.7.0";

  src = fetchFromGitHub {
    owner = "GiovanH";
    repo = "unofficial-homestuck-collection";
    rev = "v${finalAttrs.version}";
```
