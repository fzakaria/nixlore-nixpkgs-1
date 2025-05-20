From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootloadhid
Date: Tue, 20 May 2025 16:45:56 +0000
Message-ID: <409104.rc2098443997@nixpkgs.nixlore.dev>
In-Reply-To: <409104.patch.d6fa60faf1e9@nixpkgs.nixlore.dev>
References: <409104@nixpkgs.nixlore.dev> <409104.patch.d6fa60faf1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409104#discussion_r2098443997
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootloadhid/package.nix b/pkgs/by-name/bo/bootloadhid/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    cd commandline/
> +    make
> +
> +    runHook postBuild
> +  '';

```suggestion
  setSourceRoot = "sourceRoot=$(echo */commandline)"
```
