From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Wed, 11 Sep 2024 16:53:30 +0000
Message-ID: <337953.rc1755168325@nixpkgs.nixlore.dev>
In-Reply-To: <337953.r2297922685@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.r2297922685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1755168325
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrixzulipbridge/package.nix b/pkgs/by-name/ma/matrixzulipbridge/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "GearKite";
> +    repo = "MatrixZulipBridge";
> +    rev = "v${version}";
> +    hash = "sha256-5bDqZb8xx5SjThZUSmOcctwo6B15cjkIwA26QNfED2A=";
> +  };
> +
> +  build-system = with python3Packages; [

```suggestion
  build-system = [
```

`poetry-core`, `buildPythonApplication`, all of the dependencies, etc. need to be used directly and copied into the imports list at the top. That's how nix knows to rebuild this package when one of those dependencies are updated.
