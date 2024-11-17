From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendataeditor: init at 1.0.0
Date: Sun, 17 Nov 2024 16:26:27 +0000
Message-ID: <323575.rc1845516031@nixpkgs.nixlore.dev>
In-Reply-To: <323575.patch.da8be0559089@nixpkgs.nixlore.dev>
References: <323575@nixpkgs.nixlore.dev> <323575.patch.da8be0559089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323575#discussion_r1845516031
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-data-editor/package.nix b/pkgs/by-name/op/open-data-editor/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      url = "https://github.com/okfn/${pname}/releases/download/v${version}/${pname}-mac-${version}.dmg";
> +      hash = "sha256-39HzXe7+BKkaP0/x+H4FlolQuy0bkqtLLpTbd7n2TkY=";
> +    };
> +    x86_64-linux = {
> +      url = "https://github.com/okfn/${pname}/releases/download/v${version}/${pname}-linux-${version}.AppImage";
> +      hash = "sha256-WTS2dX7j3ovfayu/iBbi5YfLKtLVhK3fFTqqTqQQemk=";
> +    };
> +  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");

```suggestion
  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
Same below.
