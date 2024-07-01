From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: init at 0.1.5
Date: Mon, 01 Jul 2024 11:53:50 +0000
Message-ID: <322492.rc1660934814@nixpkgs.nixlore.dev>
In-Reply-To: <322492.patch.da15a92f1f75@nixpkgs.nixlore.dev>
References: <322492@nixpkgs.nixlore.dev> <322492.patch.da15a92f1f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322492#discussion_r1660934814
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      repo = "bazel-central-registry";
> +      rev = "1c729c2775715fd98f0f948a512eb173213250da";
> +      hash = "sha256-1iaDDM8/v8KCOUjPgLUtZVta7rMzwlIK//cCoLUrb/s=";
> +    };
> +    installPhase = ''
> +       cp -r $src $out
> +    '';
> +  };

i think you don't need to copy twice (fetchFromGithub already puts it into the store):
```
registry = fetchFromGitHub {
      owner = "bazelbuild";
      repo = "bazel-central-registry";
      rev = "1c729c2775715fd98f0f948a512eb173213250da";
      hash = "sha256-1iaDDM8/v8KCOUjPgLUtZVta7rMzwlIK//cCoLUrb/s=";
  };
```
