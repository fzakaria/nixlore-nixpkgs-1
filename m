From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 21:11:13 +0000
Message-ID: <328713.rc1685812756@nixpkgs.nixlore.dev>
In-Reply-To: <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685812756
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -1,71 +1,72 @@
> [...]
>  {
>    imports = [
>      (lib.mkRemovedOptionModule [ "services" "ollama" "listenAddress" ]
>        "Use `services.ollama.host` and `services.ollama.port` instead.")
> +    (lib.mkRemovedOptionModule [ "services" "ollama" "sandbox" ]
> +      "Set `services.ollama.user` and `services.ollama.group` instead.")
> +    (lib.mkRemovedOptionModule [ "services" "ollama" "writablePaths" ]
> +      "The models directory is now always writable." )

```suggestion
    (lib.mkRemovedOptionModule [ "services" "ollama" "writablePaths" ]
      "The `models` directory is now always writable. To make other directories writable, use `systemd.services.ollama.serviceConfig.ReadWritePaths`." )
```
I think this should mention `systemd.services.ollama.serviceConfig.ReadWritePaths` for anyone that really does need to whitelist any directories other than `models`.
