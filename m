From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox module won't evaluate in recent nixos-unstable
Date: Fri, 19 Jan 2024 00:57:27 +0000
Message-ID: <281680.c1899462475@nixpkgs.nixlore.dev>
In-Reply-To: <281680@nixpkgs.nixlore.dev>
References: <281680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281680#issuecomment-1899462475
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related issue with an [override](https://nixos.org/manual/nixpkgs/stable/#sec-citrix-custom-certs) which used to work:
```console
❯ nix-build -E '(import <nixpkgs>{}).citrix_workspace.override { extraCerts = [ (builtins.toString (builtins.fetchurl { url = "https://cacerts.digicert.com/ThawteTLSRSACAG1.crt.pem"; sha256 = "01cgvi99hxvw9gifdy9apqp3fm2rr8fzbpspvm54qs6pgjmjlicz"; })) ]; }'
error:
       … while calling a functor (an attribute set with a '__functor' attribute)

         at «string»:1:1:

            1| (import <nixpkgs>{}).citrix_workspace.override { extraCerts = [ (builtins.toString (builtins.fetchurl { url = "https://cacerts.digicert.com/ThawteTLSRSACAG1.crt.pem"; sha256 = "01cgvi99hxvw9gifdy9apqp3fm2rr8fzbpspvm54qs6pgjmjlicz"; })) ]; }
             | ^

       … while calling a functor (an attribute set with a '__functor' attribute)

         at /nix/store/6d8shiz8iz9m9rsgs9p5367ld8ai7dsn-nixos/nixos/lib/customisation.nix:104:43:

          103|       # Re-call the function but with different arguments
          104|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                           ^
          105|       # Change the result of the function call by applying g to it

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'extraCerts'

       at /nix/store/6d8shiz8iz9m9rsgs9p5367ld8ai7dsn-nixos/nixos/pkgs/applications/networking/remote/citrix-workspace/default.nix:1:1:

            1| { lib, callPackage }:
             | ^
            2|
```
Ping @michaeladler.
