From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Sun, 05 Jan 2025 17:38:47 +0000
Message-ID: <371075.rc1903312425@nixpkgs.nixlore.dev>
In-Reply-To: <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1903312425
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.nix b/nixos/modules/services/networking/doh-server.nix
> @@ -0,0 +1,156 @@
> [...]
> +            default = [
> +              "127.0.0.1:8053"
> +              "[::1]:8053"
> +            ];
> +            description = "HTTP listen port";
> +          };
> +
> +          localAddr = lib.mkOption {

```suggestion
          local_addr = lib.mkOption {
```
Honestly I'd only leave options which need some sensible default values and drop `local_addr`, `cert` and `key` options from here since aren't needed and it's possible to set them via `settings` option without being declared here.
