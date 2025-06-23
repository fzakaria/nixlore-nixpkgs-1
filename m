From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Mon, 23 Jun 2025 19:38:03 +0000
Message-ID: <418819.rc2162401290@nixpkgs.nixlore.dev>
In-Reply-To: <418819.rc2162139870@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev> <418819.rc2162139870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#discussion_r2162401290
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sanitiseHeaderPathsHook/sanitise-header-paths-hook.bash b/pkgs/by-name/sa/sanitiseHeaderPathsHook/sanitise-header-paths-hook.bash
> @@ -0,0 +1,9 @@
> +sanitiseHeaderPaths() {
> +  while IFS= read -r -d '' header; do
> +    printf 'Sanitising header path in %s\n' "$header"
> +    sed -i "1i#line 1 \"$header\"" "$header"

> use the null terminator (`$'\0'`) instead of the empty string

According to bash's documentation this is what the empty string does.
