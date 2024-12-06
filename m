From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geminicommit: init at 0.1.0, minipom: init at 0.9.4
Date: Fri, 06 Dec 2024 07:40:01 +0000
Message-ID: <331478.rc1872731387@nixpkgs.nixlore.dev>
In-Reply-To: <331478.patch.b9bf5190579f@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev> <331478.patch.b9bf5190579f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478#discussion_r1872731387
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minipom/package.nix b/pkgs/by-name/mi/minipom/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  pnpmDeps = pnpm_9.fetchDeps {
> +    inherit pname version src;
> +    hash = "sha256-pk4ask944MHmJYZNxi1q7DWMm9yNdvNi7FGXGtXewk8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo-tauri.hook

```suggestion
    cargo-tauri.hook
    rustPlatform.bindgenHook
```
Seems to be required for Darwin
