From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Sun, 03 Nov 2024 03:49:56 +0000
Message-ID: <312995.rc1826897674@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.196f141973be@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.196f141973be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1826897674
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddit/package.nix b/pkgs/by-name/ti/tiddit/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    joblib
> +    numpy
> +    pysam
> +  ];
> +  propagatedBuildInputs = [
> +    fermi2
> +    ropebwt2
> +  ];

```suggestion
  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ fermi2 ropebwt2 ]}" ];
```

Test it yourself
