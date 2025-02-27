From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.planetary-computer: init at 1.0.0
Date: Thu, 27 Feb 2025 12:13:50 +0000
Message-ID: <383347.rc1973462213@nixpkgs.nixlore.dev>
In-Reply-To: <383347.patch.28e6f92d20a9@nixpkgs.nixlore.dev>
References: <383347@nixpkgs.nixlore.dev> <383347.patch.28e6f92d20a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383347#discussion_r1973462213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/planetary-computer/default.nix b/pkgs/development/python-modules/planetary-computer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  optional-dependencies = {
> +    adlfs = [ adlfs ];
> +    azure = [ azure-storage-blob ];
> +    all = [
> +      adlfs
> +      azure-storage-blob
> +    ];

```suggestion
  optional-dependencies = {
    adlfs = [ adlfs ];
    azure = [ azure-storage-blob ];
    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
```
