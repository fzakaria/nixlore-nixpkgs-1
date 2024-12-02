From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputmodule: init inputmodule-control (pkg), init inputmodule (module)
Date: Mon, 02 Dec 2024 11:21:57 +0000
Message-ID: <307293.rc1865679363@nixpkgs.nixlore.dev>
In-Reply-To: <307293.patch.bcab2a1246c5@nixpkgs.nixlore.dev>
References: <307293@nixpkgs.nixlore.dev> <307293.patch.bcab2a1246c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307293#discussion_r1865679363
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inputmodule-control/package.nix b/pkgs/by-name/in/inputmodule-control/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "st7306-0.8.2" = "sha256-YTFVedMnt+fMZ9zs/LaEpJ+w6qOWyLNg+6Afo2+Uzls=";
> +      "vis-core-0.1.0" = "sha256-Jw0UMBT/ddNzILAIEHwgcvqvuPDaJmjzoLUcTQMpWe8=";
> +    };
> +  };

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "";
```
Please check whether you can use the new cargo fetcher #349360
