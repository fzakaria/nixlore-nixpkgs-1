From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add promptfont
Date: Sat, 12 Dec 2026 12:03:23 +0000
Message-ID: <601281.rc4898409301@nixpkgs.nixlore.dev>
In-Reply-To: <601281.patch.20b610235b6b@nixpkgs.nixlore.dev>
References: <601281@nixpkgs.nixlore.dev> <601281.patch.20b610235b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601281#discussion_r4898409301
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/promptfont/package.nix b/pkgs/by-name/pr/promptfont/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "promptfont";
> +  version = version;
> +
> +  src = fetchzip {
> +    url = "https://codeberg.org/shinmera/promptfont/releases/download/v${version}/promptfont.zip";
> +    hash = "sha256-TsJRKQ9Erg4pnKxlsRAr5a4ORPJr/CcKI76Dy4ZNVYw=";
> +    stripRoot = false;
> +  };

```suggestion
  src = fetchFromCodeberg {
    owner = "shinmera";
    repo = "promptfont";
    tag = "v${version}";
    hash = "sha256-TsJRKQ9Erg4pnKxlsRAr5a4ORPJr/CcKI76Dy4ZNVYw=";
  };
```
Why not `fetchFromCodeberg`? It would be more idiomatic, because it just clones the source code without packing it.
