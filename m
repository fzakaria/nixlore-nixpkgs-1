From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.dirigera_platform: init at 2.6.4
Date: Sun, 10 Nov 2024 17:24:22 +0000
Message-ID: <350542.rc1835745047@nixpkgs.nixlore.dev>
In-Reply-To: <350542.patch.868f95012156@nixpkgs.nixlore.dev>
References: <350542@nixpkgs.nixlore.dev> <350542.patch.868f95012156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350542#discussion_r1835745047
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  propagatedBuildInputs = [
> +    dirigera
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace custom_components/dirigera_platform/manifest.json \
> +      --replace-fail "0.0.1" "${version}"
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace custom_components/dirigera_platform/manifest.json \
      --replace-fail "0.0.1" "${version}"
  '';

  dependencies = [ dirigera ];
```
