From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclipboard: init at 1.1
Date: Mon, 20 May 2024 15:43:59 +0000
Message-ID: <311224.rc1606946785@nixpkgs.nixlore.dev>
In-Reply-To: <311224.patch.f1b079c3e0d3@nixpkgs.nixlore.dev>
References: <311224@nixpkgs.nixlore.dev> <311224.patch.f1b079c3e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311224#discussion_r1606946785
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jtanx";
> +    repo = "libclipboard";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-553hNG8QUlt/Aff9EKYr6w279ELr+2MX7nh1SKIklhA=";
> +  };
> +
> +  buildInputs = [ libxcb libXau libXdmcp ];

```suggestion
  buildInputs = [ libxcb libXau libXdmcp ]
    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
```
