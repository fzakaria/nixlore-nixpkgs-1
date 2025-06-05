From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Thu, 05 Jun 2025 09:29:21 +0000
Message-ID: <412528.rc2128394404@nixpkgs.nixlore.dev>
In-Reply-To: <412528.patch.23d0f1537ac3@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.patch.23d0f1537ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2128394404
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/0.nix b/pkgs/development/python-modules/chromadb/0.nix
> @@ -0,0 +1,211 @@
> [...]
> +    homepage = "https://github.com/chroma-core/chroma";
> +    changelog = "https://github.com/chroma-core/chroma/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      fab
> +      sarahec
> +    ];
> +    mainProgram = "chroma";

```suggestion
    mainProgram = "chroma";
    badPlatforms = [
      # Core dumped: onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered
      "aarch64-linux"
    ];
```
