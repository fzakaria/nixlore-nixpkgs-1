From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] overwitch, nixos/overwitch: init at 1.0
Date: Mon, 29 Apr 2024 23:54:29 +0000
Message-ID: <269278.rc1583958790@nixpkgs.nixlore.dev>
In-Reply-To: <269278.patch.3598ec3b65dd@nixpkgs.nixlore.dev>
References: <269278@nixpkgs.nixlore.dev> <269278.patch.3598ec3b65dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269278#discussion_r1583958790
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/overwitch/default.nix b/pkgs/applications/audio/overwitch/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "overwitch";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dagargo";
> +    repo = pname;

```suggestion
    repo = "overwitch";
```
The pattern of using `rec` to pull `repo` from `pname` has become somewhat unfavored since this PR was made. Sorry to be a bother, but I'd recommend simply repeating the string `"overwitch"` here. For context see [the finalAttrs pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) and [related discussions about rec](https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293).
