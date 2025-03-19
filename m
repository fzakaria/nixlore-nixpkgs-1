From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countryfetch: init at 0.1.9
Date: Wed, 19 Mar 2025 17:41:28 +0000
Message-ID: <387620.rc2003909865@nixpkgs.nixlore.dev>
In-Reply-To: <387620.patch.94e7e165dac5@nixpkgs.nixlore.dev>
References: <387620@nixpkgs.nixlore.dev> <387620.patch.94e7e165dac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387620#discussion_r2003909865
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/countryfetch/package.nix b/pkgs/by-name/co/countryfetch/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "countryfetch";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-KdFgY54vXLmq6IZfJzZ1IeZ2eQuNJoCRZUV3rVuPpcY=";
> +  };
> +
> +  postPatch = ''
> +    ${lib.getExe' yq "tomlq"} -ti '.dependencies.openssl.features[] |= select(.!="vendored")' countryfetch/Cargo.toml
> +  '';

```suggestion
  postPatch = ''
    tomlq -ti '.dependencies.openssl.features[] |= select(.!="vendored")' countryfetch/Cargo.toml
  '';
```
And add `yq` to `nativeBuildInputs`.
