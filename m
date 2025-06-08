From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Sun, 08 Jun 2025 20:50:06 +0000
Message-ID: <415035.rc2134823676@nixpkgs.nixlore.dev>
In-Reply-To: <415035.patch.9b1400ac9990@nixpkgs.nixlore.dev>
References: <415035@nixpkgs.nixlore.dev> <415035.patch.9b1400ac9990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415035#discussion_r2134823676
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "pulsemeeter";
> +  version = "1.2.14";
> +
> +  src = fetchFromGitHub {
> +    owner = "theRealCarneiro";
> +    repo = "pulsemeeter";
> +    rev = "v${version}";

```suggestion
    tag= "v${finalAttrs.version}";
```

`tag` is usually used over `rev` in order to not accidentally fetch a branch when looking for a fixed release
