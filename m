From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sockstat: init at 1.1.0
Date: Mon, 20 Jan 2025 20:44:22 +0000
Message-ID: <375344.rc1922832805@nixpkgs.nixlore.dev>
In-Reply-To: <375344.patch.be661baa7d89@nixpkgs.nixlore.dev>
References: <375344@nixpkgs.nixlore.dev> <375344.patch.be661baa7d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375344#discussion_r1922832805
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sockstat/package.nix b/pkgs/by-name/so/sockstat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-7VfideKNWlWb9nnAL2TK7HiD0T5EJsQiagT2kPMwrdA=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm0755 sockstat -t $out/bin

```suggestion
    installBin sockstat
```

And add `installShellFiles` to `nativeBuildInputs`.
