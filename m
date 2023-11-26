From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sun, 26 Nov 2023 02:26:34 +0000
Message-ID: <269551.rc1405300182@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404815546@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404815546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1405300182
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,82 @@
> [...]
> +      nativeBuildInputs = [ pkgs.unixtools.xxd ];
> +      inherit message;
> +    } ''
> +      printf "%s" "$message" | xxd -i -n message >main.c
> +      cat <<EOF >>main.c
> +      #include <stdio.h>
> +      int main() {
> +        fwrite(message, sizeof(unsigned char), message_len, stderr);

Yeah, that's what I ended up doing. The arguments aren't necessary.
