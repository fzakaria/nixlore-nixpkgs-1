From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Mon, 23 Jun 2025 17:44:43 +0000
Message-ID: <418819.rc2162139870@nixpkgs.nixlore.dev>
In-Reply-To: <418819.patch.1b28a1e224d6@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev> <418819.patch.1b28a1e224d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#discussion_r2162139870
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sanitiseHeaderPathsHook/sanitise-header-paths-hook.bash b/pkgs/by-name/sa/sanitiseHeaderPathsHook/sanitise-header-paths-hook.bash
> @@ -0,0 +1,9 @@
> +sanitiseHeaderPaths() {
> +  while IFS= read -r -d '' header; do
> +    printf 'Sanitising header path in %s\n' "$header"
> +    sed -i "1i#line 1 \"$header\"" "$header"

```suggestion
  local header
  while IFS= read -r -d $'\0' header; do
    nixLog "sanitising header path in $header"
    sed -i "1i#line 1 \"$header\"" "$header"
```

1. declare `header` as a local variable so it is no longer in scope when the function returns
2. use the null terminator (`$'\0'`) instead of the empty string
3. use `nixLog` instead of `printf` (message changed to use lower case because `nixLog` prefixes messages with the name of the enclosing function, so we'll see `sanitiseHeaderPaths: sanitising header path in blarg`)
