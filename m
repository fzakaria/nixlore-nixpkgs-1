From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmium-tool: fix build with gcc14
Date: Sun, 05 Jan 2025 10:53:15 +0000
Message-ID: <370549.rc1903245166@nixpkgs.nixlore.dev>
In-Reply-To: <370549.patch.4f95b68b81f7@nixpkgs.nixlore.dev>
References: <370549@nixpkgs.nixlore.dev> <370549.patch.4f95b68b81f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370549#discussion_r1903245166
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium-tool/package.nix b/pkgs/by-name/os/osmium-tool/package.nix
> @@ -25,6 +26,18 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-DObqbzdPA4RlrlcZhqA0MQtWBE+D6GRD1pd9U4DARIk=";
>    };
>  
> +  patches = [
> +    # https://github.com/osmcode/osmium-tool/issues/276

The two patches correspond to the commits of PR Tencent/rapidjson#719. While that PR is linked in the description of the mentioned upstream issue osmcode/osmium-tool#276, I feel the PR should be mentioned here explicitly as a source, e.g.

```suggestion
    # Work around https://github.com/osmcode/osmium-tool/issues/276
    # by applying changes from https://github.com/Tencent/rapidjson/pull/719
```

(… especially as upstream osmium-tool chose another path (replacing rapidjson, see osmcode/osmium-tool#277) for avoiding the problem.)
