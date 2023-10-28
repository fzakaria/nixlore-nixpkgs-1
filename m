From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: fix failing build
Date: Sat, 28 Oct 2023 03:59:08 +0000
Message-ID: <263548.rc1375160181@nixpkgs.nixlore.dev>
In-Reply-To: <263548.patch.92ad36561736@nixpkgs.nixlore.dev>
References: <263548@nixpkgs.nixlore.dev> <263548.patch.92ad36561736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263548#discussion_r1375160181
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -17,18 +19,18 @@
> [...]
> -    hash = "sha256-8BkbO7C8cYDIQWWCKaXFjfD45L5KVG1tDZJl+uW5g9g=";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-BI6JyYKESAGOsn1Q1G+0p75M3AJOTaz48DU72hfqSoE=";
>    };
>  
>    nativeBuildInputs = [
> +    poetry-core

```suggestion
```
It's too strange. I don't think we need poetry-core for build.
https://github.com/r0x0r/pywebview/blob/bf3005e96ad943ad8c6e407dc508e55dc189bcca/pyproject.toml#L1-L3
