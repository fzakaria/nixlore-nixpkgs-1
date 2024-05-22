From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: init at 0.4.0
Date: Wed, 22 May 2024 12:21:39 +0000
Message-ID: <313653.rc1609851695@nixpkgs.nixlore.dev>
In-Reply-To: <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
References: <313653@nixpkgs.nixlore.dev> <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313653#discussion_r1609851695
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gale/default.nix b/pkgs/games/gale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner =  "Kesomannen";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-yo/Mcvrt/Kn1Zlz7lbL3n7eyT2L9dJA5PTGgWLuxJ9M=";
> +  };

```suggestion
buildNpmPackage (finalAttrs: {

  pname = "gale";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "Kesomannen";
    repo = "${finalAttrs.pname}";
    rev = "${finalAttrs.version}";
    sha256 = "sha256-yo/Mcvrt/Kn1Zlz7lbL3n7eyT2L9dJA5PTGgWLuxJ9M=";
  };
```

`rec` is apparently old-hat and `finalAttrs` is the future. [The manual shows otherwise for buildNpmPackage](https://nixos.org/manual/nixpkgs/unstable/#javascript-tool-specific), but this is a suggestion I always see in PRs.
