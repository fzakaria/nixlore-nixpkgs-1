From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buckets: init at 0.75.0
Date: Mon, 02 Dec 2024 11:43:44 +0000
Message-ID: <346573.rc1865706429@nixpkgs.nixlore.dev>
In-Reply-To: <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
References: <346573@nixpkgs.nixlore.dev> <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346573#discussion_r1865706429
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  name = pname;
> +  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libsodium ];
> +  extraInstallCommands = ''
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname}

```suggestion
    wrapProgram $out/bin/buckets
```
Same below.
#277994
