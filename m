From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.3.0
Date: Fri, 02 Feb 2024 08:26:53 +0000
Message-ID: <285702.rc1475720876@nixpkgs.nixlore.dev>
In-Reply-To: <285702.patch.4f834f23e445@nixpkgs.nixlore.dev>
References: <285702@nixpkgs.nixlore.dev> <285702.patch.4f834f23e445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285702#discussion_r1475720876
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'emoji = "^2.9"' 'emoji = "^2"' \
> +  '';
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.poetry-core
> +  ];

Would it still work using the relax deps hook instead?

```suggestion
  nativeBuildInputs = [
    python3.pkgs.poetry-core
    python3.pkgs.pythonRelaxDepsHook
  ];
  
  pythonRelaxDeps = [ "emoji" ];
```
