From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: add optional-dependencies.zstd; streamlink: add the decompress extra
Date: Wed, 18 Jun 2025 04:04:50 +0000
Message-ID: <397479.rc2153590928@nixpkgs.nixlore.dev>
In-Reply-To: <397479.patch.adb5e9697c0f@nixpkgs.nixlore.dev>
References: <397479@nixpkgs.nixlore.dev> <397479.patch.adb5e9697c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397479#discussion_r2153590928
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamlink/package.nix b/pkgs/by-name/st/streamlink/package.nix
> @@ -39,19 +42,29 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    ]
> +    ++ lib.attrVals extras optional-dependencies;
> +
> +  optional-dependencies = with python3Packages; {
> +    decompress = [
> +      urllib3.optional-dependencies.brotli
> +      urllib3.optional-dependencies.zstd
> +    ];

```suggestion
    decompress = 
      urllib3.optional-dependencies.brotli
      ++ urllib3.optional-dependencies.zstd;
```

or maybe use `lib.concatLists`
