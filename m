From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: init at 6.2.2
Date: Mon, 21 Apr 2025 01:34:48 +0000
Message-ID: <400403.rc2051862620@nixpkgs.nixlore.dev>
In-Reply-To: <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
References: <400403@nixpkgs.nixlore.dev> <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400403#discussion_r2051862620
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cortex-command-community-project";
> +  version = "6.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cortex-command-community";
> +    repo = "Cortex-Command-Community-Project";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

There is a chance that upstream will name a tag with the same name as a `git` HEAD, which can cause issues with this fetcher's fixed output derivation if upstream pushes to that branch. Since we want the tags, which are usually less prone to change, we can use the `tag` attribute that automatically prefixes the value with `refs/tags`, preventing the fetcher from fetching anything that's not a tag.
