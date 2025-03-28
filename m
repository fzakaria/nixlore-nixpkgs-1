From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rusty rain
Date: Fri, 28 Mar 2025 00:05:28 +0000
Message-ID: <393284.rc2017740282@nixpkgs.nixlore.dev>
In-Reply-To: <393284.patch.7d5364bc2e11@nixpkgs.nixlore.dev>
References: <393284@nixpkgs.nixlore.dev> <393284.patch.7d5364bc2e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393284#discussion_r2017740282
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rusty-rain/package.nix b/pkgs/by-name/ru/rusty-rain/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  meta = {
> +    description = "A cross platform matrix rain made with Rust";
> +    homepage = "https://github.com/cowboy8625/rusty-rain";
> +    changelog = "https://github.com/cowboy8625/rusty-rain/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/cowboy8625/rusty-rain/blob/v${finalAttrs.version}/CHANGELOG.md";
```
see #367739
