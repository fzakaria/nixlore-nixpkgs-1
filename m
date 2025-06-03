From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 20:13:32 +0000
Message-ID: <406740.rc2124846015@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.5038b7f0f50a@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.5038b7f0f50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124846015
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -40,111 +48,146 @@ let
> [...]
> +        libPath =
> +          if selection.pname != "cutensor" then
> +            null
> +          else
> +            let
> +              cudaMajorVersion = versions.major cudaMajorMinorVersion;
> +            in
> +            if cudaMajorMinorVersion == "10.2" then cudaMajorMinorVersion else cudaMajorVersion;

```suggestion
          else if cudaMajorMinorVersion == "10.2" then
            cudaMajorMinorVersion
          else
            versions.major cudaMajorMinorVersion;
```
