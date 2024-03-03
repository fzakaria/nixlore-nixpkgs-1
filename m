From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Sun, 03 Mar 2024 01:41:33 +0000
Message-ID: <290363.rc1510126392@nixpkgs.nixlore.dev>
In-Reply-To: <290363.rc1509976420@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev> <290363.rc1509976420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#discussion_r1510126392
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -16,12 +21,22 @@ in {
>            Specifies the bind address on which the ollama server HTTP interface listens.
>          '';
>        };
> +      acceleration = lib.mkOption {

Config is a global nixpkgs setting that is used amongst other things to setup cuda support for a machine.
It can be used in modules or in packages, since its a nixpkgs related setting.
Im not aware of another way to emable cuda on a machine. But it seems you use cuda without this setting , is that correct ?
For an example of where it is used, the torch python package uses it if i remember correctly and llama-cpp for sure.
I am on my phone so its not convenient to put links, but let me know if you need them and ill add them when i get on a computer.
Let me know if anything doesnt make sense.
