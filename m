From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sun, 19 Jan 2025 05:18:07 +0000
Message-ID: <369259.rc1921419615@nixpkgs.nixlore.dev>
In-Reply-To: <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1921419615
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  patches = [
> +    # This should fail, and be removed for releases after 1.1.4,
> +    # see https://github.com/Open-Wine-Components/umu-launcher/pull/289
> +    (replaceVars ./no-umu-version-json.patch { inherit version; })
> +    # Patch the python installer call to use --prefix instead of --destdir
> +    # Ideally, a change should be upstreamed, that adds both arguments
> +    # if their respective variables are set.

```suggestion
    # See https://github.com/Open-Wine-Components/umu-launcher/pull/343
```

I've opened an upstream PR, so let's link to it :upside_down_face:
