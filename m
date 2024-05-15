From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/stalwart-mail: Fix tests for version 0.6
Date: Wed, 15 May 2024 03:26:52 +0000
Message-ID: <311592.rc1600895654@nixpkgs.nixlore.dev>
In-Reply-To: <311592.patch.afc93001b300@nixpkgs.nixlore.dev>
References: <311592@nixpkgs.nixlore.dev> <311592.patch.afc93001b300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311592#discussion_r1600895654
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stalwart-mail.nix b/nixos/tests/stalwart-mail.nix
> @@ -40,12 +40,12 @@ in import ./make-test-python.nix ({ lib, ... }: {
>            };
>          };
>  
> -        session.auth.mechanisms = [ "PLAIN" ];
> -        session.auth.directory = "in-memory";
> +        session.auth.mechanisms = [ [ "plain" ] ];
> +        #session.auth.directory = "memory";

I don't think that we need those lines commented out in the test.
I assume (I am just scrolling over atm) that those are the defaults in the module or by stalwart, thus we are no longer setting them here?

Also it confuses me that we then still have to define the directory itself.
