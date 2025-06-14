From: "lukasngl" <lukasngl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Sat, 14 Jun 2025 19:04:29 +0000
Message-ID: <416733.rc2147167983@nixpkgs.nixlore.dev>
In-Reply-To: <416733.rc2147035725@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.rc2147035725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2147167983
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -17,6 +18,13 @@ buildPecl {
>      hash = "sha256-UhpE9QXChqKLBqutpQ2Y6neo/ULlJGNojf9DCYJfQMU=";
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      url = "https://github.com/systemd/php-systemd/pull/8.diff";
> +      hash = "sha256-g73qI6gKpj5keaGIXdujcii8IWSSBUK9h8gUUVNcKVc=";
> +    })

Okay, the patche consists of two commits, that are QoL improvements and do not have to be added, but would be nice:
- [1/2] https://github.com/systemd/php-systemd/pull/8/commits/0f25ec9aab7747e85445a48213020ea6adda3658 provides arginfo, which would surpress the *warning* about missing arginfo.
- [2/2] https://github.com/systemd/php-systemd/pull/8/commits/23575461b8cc55fa9c4132a58393b6438c2aff5c would print the location in the php code, not the c code, where `sd_journal_send` was called

Should I remove the patch (and leave it to an overlay) or just add the former comments?
