From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttx-cli: init at 1.11.0
Date: Wed, 13 Nov 2024 21:23:36 +0000
Message-ID: <337730.rc1841183970@nixpkgs.nixlore.dev>
In-Reply-To: <337730.patch.2b71ca95bac9@nixpkgs.nixlore.dev>
References: <337730@nixpkgs.nixlore.dev> <337730.patch.2b71ca95bac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337730#discussion_r1841183970
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mqttx-cli/package.nix b/pkgs/by-name/mq/mqttx-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeBuildInputs = [
> +    nodejs
> +    yarnConfigHook
> +    yarnInstallHook
> +  ];
> +
> +  preConfigure = ''
> +    cd cli

```suggestion
    export HOME="$(mktemp -d)"
    cd cli
```
Might fix the build failure.
