From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 12:44:14 +0000
Message-ID: <277459.rc1438586981@nixpkgs.nixlore.dev>
In-Reply-To: <277459.rc1438468114@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.rc1438468114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438586981
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    pname = "treedome-ui";
> +
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = "${src}/yarn.lock";
> +      sha256 = "sha256-rV5jKKnbMutaG5o8gRKgs/uoKwbIkxAPIcx6VWG7mm4=";
> +    };
> +
> +    packageJSON = "${src}/package.json";

Don't need to do it on the `yarnLock`. Only reason `packageJSON` needs it is because `mkYarnPackage` needs to parse the JSON file, so it uses `builtins.readFile` to read it. Since the `package.json` file is a part of the `src` derivation, that results in IFD.
