From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msecli: init at 10.01.012024.00
Date: Fri, 23 Aug 2024 14:24:19 +0000
Message-ID: <328352.rc1729064889@nixpkgs.nixlore.dev>
In-Reply-To: <328352.patch.a284d741a62a@nixpkgs.nixlore.dev>
References: <328352@nixpkgs.nixlore.dev> <328352.patch.a284d741a62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328352#discussion_r1729064889
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-IszdD/9fAh+JA26bSR1roXSo8LDU/rf4CuRI3HjU1xc=";
> +  };
> +
> +  buildInputs = [ zlib ];
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  unpackEnv = buildFHSEnv { name = "${pname}-unpackEnv"; };

```suggestion
  unpackEnv = buildFHSEnv { name = "msecli-unpackEnv"; };
```
Changing `pname` shouldn't alter the derivation.
