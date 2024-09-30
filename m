From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spiel: init at 0.5.1
Date: Mon, 30 Sep 2024 00:48:35 +0000
Message-ID: <345350.rc1780265573@nixpkgs.nixlore.dev>
In-Reply-To: <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
References: <345350@nixpkgs.nixlore.dev> <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345350#discussion_r1780265573
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spiel/package.nix b/pkgs/by-name/sp/spiel/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +python312Packages.buildPythonApplication rec {
> +  pname = "spiel";
> +  version = "0.5.1";
> +
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    pname = "spiel";
    inherit version;
```
`pname` shouldn't be interpolated.
