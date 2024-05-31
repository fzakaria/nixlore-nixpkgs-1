From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eta: init at 1.0.1
Date: Fri, 31 May 2024 15:27:04 +0000
Message-ID: <316022.rc1622591573@nixpkgs.nixlore.dev>
In-Reply-To: <316022.patch.ce3c0ade8578@nixpkgs.nixlore.dev>
References: <316022@nixpkgs.nixlore.dev> <316022.patch.ce3c0ade8578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316022#discussion_r1622591573
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eta/package.nix b/pkgs/by-name/et/eta/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  outputs = [
> +    "out"
> +    "man"
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

```suggestion
  makeFlags = [ "PREFIX=$(out)" "CC=cc" ];
```

Otherwise it's gcc and will fail on darwin
