From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:26:57 +0000
Message-ID: <530353.rc3406742612@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406742612
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612232657.LEDahRif_odbV9_HC1xw_K36Hg8oNpldGA4eDGVzRJg@z>

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.5.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "spatialaudio";
> +    repo = "jackclient-python";
> +    rev = version;
> +    hash = "sha256-SqDHFUlAtGbT/UJALykPvdP7+5KUlZkMpwYDjq+rU98=";
> +  };

Also, nit, could be:

```nix
fetchPypi {
  inherit (finalAttrs) pname version;
  hash = "sha256-6Eggl+Ui8OLvDvuVxWYpMuiQNA+OpK1m/ON8OslghCY=";
}
```

if you set `pname` to `jack_client`, which arguably it should be.
