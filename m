From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Tue, 04 Jun 2024 07:04:28 +0000
Message-ID: <316248.rc1625461416@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1625461416
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -31,86 +38,100 @@ let
> [...]
> +  pyproject = true;
> +
> +  # The custom hook tries to run `npm install` in `buildPhase`.
> +  # We don't have to worry, as nodejs depedencies are managed by `frontend` drv.
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '[tool.hatch.build.hooks.custom]' "" \
> +      --replace ', build = "open_webui/frontend"' ""

```suggestion
      --replace-fail '[tool.hatch.build.hooks.custom]' "" \
      --replace-fail ', build = "open_webui/frontend"' ""
```
