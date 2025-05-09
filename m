From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creduce: move to by-name; 2.10.0 - > 2.10.0-unstable-2024-06-01
Date: Fri, 09 May 2025 15:26:25 +0000
Message-ID: <405598.rc2081930180@nixpkgs.nixlore.dev>
In-Reply-To: <405598.patch.3a18d86937ea@nixpkgs.nixlore.dev>
References: <405598@nixpkgs.nixlore.dev> <405598.patch.3a18d86937ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405598#discussion_r2081930180
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creduce/package.nix b/pkgs/by-name/cr/creduce/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  # so let's make sure it knows where to find it:
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace creduce/creduce_utils.pm --replace-fail "lscpu" "${lib.getExe' util-linux "lscpu"}"
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    makeWrapper

Usually recommended
```suggestion
    makeBinaryWrapper
```
