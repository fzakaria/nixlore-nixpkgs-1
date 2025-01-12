From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: 0.6 -> 1.0-unstable-2021-09-12
Date: Sun, 12 Jan 2025 04:57:56 +0000
Message-ID: <372840.rc1912368052@nixpkgs.nixlore.dev>
In-Reply-To: <372840.patch.623a417ee586@nixpkgs.nixlore.dev>
References: <372840@nixpkgs.nixlore.dev> <372840.patch.623a417ee586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372840#discussion_r1912368052
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msgpack-tools/package.nix b/pkgs/by-name/ms/msgpack-tools/package.nix
> @@ -3,49 +3,68 @@
> [...]
> +  preBuild = ''
> +        cat > config.mk <<EOF
> +    ${
> +      if configure_host == null then
> +        ""
> +      else
> +        "HOST = ${configure_host}\nTOOL_PREFIX = ${configure_host}-\n"
> +    }

```suggestion
    ${lib.optionalString (configure_host != null)
      "HOST = ${configure_host}\nTOOL_PREFIX = ${configure_host}-\n"
    }
```
