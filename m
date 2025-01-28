From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombl: init at 0.2.3
Date: Tue, 28 Jan 2025 21:27:29 +0000
Message-ID: <368329.rc1932879847@nixpkgs.nixlore.dev>
In-Reply-To: <368329@nixpkgs.nixlore.dev>
References: <368329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368329#discussion_r1932879847
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tombl/package.nix b/pkgs/by-name/to/tombl/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "snyball";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-XHvAgJ8/+ZkBxwZpMgaDchr0hBa1FXAd/j1+HH9N6qw=";
> +  };
> +
> +  cargoHash = "sha256-w6LiKSH0koxtWxieyob9e+u5kRdbJOda2mtD4FQBxq0=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "";
```
We are moving to a new cargo fetcher nixpkgs-wide, please regenerate the hash.
