From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noita-entangled-worlds: init at 0.32.5
Date: Thu, 19 Dec 2024 00:44:21 +0000
Message-ID: <365769.rc1890995447@nixpkgs.nixlore.dev>
In-Reply-To: <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev> <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769#discussion_r1890995447
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +  buildInputs = [
> +    steam-run
> +  ];
> +  unpackPhase = ''
> +    mkdir source
> +    unzip $src -d source
> +  '';

```suggestion
  src = fetchzip {
    url = "https://github.com/IntQuant/noita_entangled_worlds/releases/download/v${finalAttrs.version}/noita-proxy-linux.zip";
    sha256 = "sha256-qvcSf82RqPoRVwVVWqMcQNEa03b/asLgBwD5hsbyBoE=";
    stripRoot = false;
  };

  nativeBuildInputs = [
    makeWrapper
  ];
  buildInputs = [
    steam-run
  ];
```

Then delete the `source` prefix from the install phase, and don't forget to fix up the top-of-file set of dependencies by removing `unzip` and replacing `fetchurl` with `fetchzip`.
