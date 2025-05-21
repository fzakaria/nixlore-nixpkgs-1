From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-ai: init at v0.0.9
Date: Wed, 21 May 2025 12:52:38 +0000
Message-ID: <408030.rc2100215759@nixpkgs.nixlore.dev>
In-Reply-To: <408030.patch.efcebff826d9@nixpkgs.nixlore.dev>
References: <408030@nixpkgs.nixlore.dev> <408030.patch.efcebff826d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408030#discussion_r2100215759
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-ai/package.nix b/pkgs/by-name/ku/kubectl-ai/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/{cmd,kubectl-ai}
> +  '';
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

`kubectl-ai version` should display the correct version of the tool.

```suggestion
    "-w"
    "-X main.version=${finalAttrs.version}"
```
