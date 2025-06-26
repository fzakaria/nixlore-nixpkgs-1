From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: init at 0.1.5
Date: Thu, 26 Jun 2025 13:01:53 +0000
Message-ID: <419945.rc2169019912@nixpkgs.nixlore.dev>
In-Reply-To: <419945.rc2169015080@nixpkgs.nixlore.dev>
References: <419945@nixpkgs.nixlore.dev> <419945.rc2169015080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419945#discussion_r2169019912
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-yoUAOo8OwUWG0gyI5AdwfRFzSZvSCd3HYzzpJRvdbiM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gitMinimal

I was trying to fix:

```
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
```

I tried also `leaveDotGit = true;` but this didn't work either

I'll remove it since we don't need it
