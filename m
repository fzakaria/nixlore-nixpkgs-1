From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler: fix hash
Date: Tue, 05 Dec 2023 23:59:23 +0000
Message-ID: <272373.rc1416442325@nixpkgs.nixlore.dev>
In-Reply-To: <272373.patch.fc5909d3dce1@nixpkgs.nixlore.dev>
References: <272373@nixpkgs.nixlore.dev> <272373.patch.fc5909d3dce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272373#discussion_r1416442325
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -19,12 +19,8 @@ in rec {
> [...]
>        rev = "v${version}";
> -      # REMOVEME: this should only be a problem for specifically v0.9.3
> -      # When fetching submodules without deep clone we get the following error:
> -      # "Server does not allow request for unadvertised object"
> -      deepClone = true;
>        fetchSubmodules = true;
> -      sha256 = "sha256-txWwW5vqTblNgVIXdDkpNNZOXpY0udMaz4Wog1GobzE=";
> +      sha256 = "sha256-QaddVnKxsGTQcpMCVA4vvsuSqjDThvB7izKMeWWrbO8=";

```suggestion
      sha256 = "";
```

Can you get the hash again? It shouldn’t be the same without `deepClone`
