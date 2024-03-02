From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Sat, 02 Mar 2024 18:00:29 +0000
Message-ID: <290363.rc1510013545@nixpkgs.nixlore.dev>
In-Reply-To: <290363.rc1509976420@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev> <290363.rc1509976420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#discussion_r1510013545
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

so inside the ollama package, you could have
```
acceleration ? if config.supportCuda then "cuda" else if config.supportRocm then "rocm" else null
```
then you probably don't need to keep the acceleration option in the module. If people have cuda or rocm enabled, they probably want to use the acceleration automatically and they have the "right" llama package on their system.

Does it make sense ? (let me know if this is still too vague).
