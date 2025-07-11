From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] claude-squad: init at 1.0.10
Date: Fri, 11 Jul 2025 05:35:19 +0000
Message-ID: <424155.rc2199651217@nixpkgs.nixlore.dev>
In-Reply-To: <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev> <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155#discussion_r2199651217
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule rec {
> +  pname = "claude-squad";
> +  version = "1.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "smtg-ai";
> +    repo = "claude-squad";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Most of forge fetchers now use `tag` for fetching on tags
