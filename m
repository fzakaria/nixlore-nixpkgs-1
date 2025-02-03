From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-container-registry: Add workaround for failing upstream tests
Date: Mon, 03 Feb 2025 14:02:20 +0000
Message-ID: <379093.rc1939427792@nixpkgs.nixlore.dev>
In-Reply-To: <379093.patch.b441f2e55d48@nixpkgs.nixlore.dev>
References: <379093@nixpkgs.nixlore.dev> <379093.patch.b441f2e55d48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379093#discussion_r1939427792
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
> @@ -27,6 +32,12 @@ buildGoModule rec {
> [...]
>          'func TestHTTPChecker(t *testing.T) {' \
>          'func TestHTTPChecker(t *testing.T) { t.Skip("Test requires network connection")'
> +
> +    # Add workaround for failing test due to function type mismatch (args vs return) by upstream
> +    substituteInPlace registry/storage/driver/base/regulator_test.go \
> +      --replace \
> +        'require.Equal(t, limit, r.available, "r.available")' \
> +        'require.Equal(t, limit, int(r.available), "r.available")'

I'd probably gone with a .patch file, as that is more sensitive to upstream changes. And I guess we'd like to notice if upstream has fixed that test.

But as long as this is also filed as an upstream issue, these substitutions are hopefully just a short-term fix, so I'm okay with that as well.
