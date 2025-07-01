From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enry: init at 1.3.0
Date: Tue, 01 Jul 2025 06:50:44 +0000
Message-ID: <421357.rc2176573100@nixpkgs.nixlore.dev>
In-Reply-To: <421357.patch.5b2aee74c200@nixpkgs.nixlore.dev>
References: <421357@nixpkgs.nixlore.dev> <421357.patch.5b2aee74c200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421357#discussion_r2176573100
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enry/package.nix b/pkgs/by-name/en/enry/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    filename="$(nix-instantiate --eval -E "with import ./. {}; (builtins.unsafeGetAttrPos \"version\" enry).file" | tr -d '"')"
> +    sed -i "s/commitHash = \"[^\"]*\"/commitHash = \"$commit_hash\"/" $filename
> +
> +    nix-update enry
> +  '';
> +
> +  meta = {
> +    description = "Programming language detector based on go-enry/go-enry/v2 library.";

```suggestion
    description = "Programming language detector based on go-enry/go-enry/v2 library";
```
