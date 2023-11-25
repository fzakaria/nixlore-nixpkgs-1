From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:29:54 +0000
Message-ID: <269551.rc1404818599@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404815546@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404815546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404818599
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

Nice idea, but a little awkward to implement.

I guess we could null-terminate the message and start treating it as a printf format string?

Or maybe we just print out an additional line before the message. Something like:
```
Command could not start: ./foo bar baz
You seem to be trying<...>
```
