From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: init at 0.11.3
Date: Fri, 16 May 2025 07:46:05 +0000
Message-ID: <405945.rc2092520571@nixpkgs.nixlore.dev>
In-Reply-To: <405945.patch.bb1101507aae@nixpkgs.nixlore.dev>
References: <405945@nixpkgs.nixlore.dev> <405945.patch.bb1101507aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405945#discussion_r2092520571
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  preInstallCheck = lib.optional (stdenv.hostPlatform.isDarwin && withPodman) ''
> +    # Otherwise test suite assumes podman machine is *running*
> +    export RAMALAMA_CONTAINER_ENGINE=podman
> +  '';

```suggestion
  # Otherwise test suite assumes podman machine is *running*
  preInstallCheck = lib.optional (stdenv.hostPlatform.isDarwin && withPodman) ''
    export RAMALAMA_CONTAINER_ENGINE=podman
  '';
```

This is better
