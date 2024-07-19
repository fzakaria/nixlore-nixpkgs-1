From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 21:42:12 +0000
Message-ID: <328519.rc1685019272@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1684989032@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1684989032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685019272
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,87 @@
> [...]
> +      mv $out/bin/go $out/bin/go-encore
> +    '';
> +
> +  meta = with lib; {
> +    description = "Encore's rolling fork of Go with added automatic tracing & instrumentation";
> +    homepage = "https://encore.dev";
> +    maintainers = with maintainers; [ luisnquin ];
> +    platforms = platforms.linux;

Of course, I'm currently delivering this package in [this flake](https://github.com/luisnquin/nixpkgs-extra) first.

Just clone it, run `nix build` and execute the following commands:
```shell
cd "$(mktemp -d --suffix="-temp-env")"
/path/to/.../result/bin/encore app create --example=url-shortener # specify project name
cd <project-name>
/path/to/.../result/bin/encore run

```
You will need to have `docker` available in your system.
