From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundconverter: 4.0.3 -> 4.0.5
Date: Wed, 24 Apr 2024 06:05:23 +0000
Message-ID: <306447.rc1577316064@nixpkgs.nixlore.dev>
In-Reply-To: <306447.patch.5e94864f85ac@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev> <306447.patch.5e94864f85ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447#discussion_r1577316064
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    makeWrapperArgs+=(--prefix PYTHONPATH : ${python3.pkgs.makePythonPath propagatedBuildInputs})
> +  '';
> +
> +  # Necessary to set GDK_PIXBUF_MODULE_FILE.
> +  strictDeps = false;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

tracking issue: #292468
