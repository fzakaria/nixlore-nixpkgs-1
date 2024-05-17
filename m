From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twm: 0.9.0 -> 0.9.1, add updateScript
Date: Fri, 17 May 2024 02:07:10 +0000
Message-ID: <312304.rc1604253696@nixpkgs.nixlore.dev>
In-Reply-To: <312304.patch.73861211016f@nixpkgs.nixlore.dev>
References: <312304@nixpkgs.nixlore.dev> <312304.patch.73861211016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312304#discussion_r1604253696
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/twm/default.nix b/pkgs/tools/misc/twm/default.nix
> @@ -5,26 +5,29 @@
> [...]
> +  cargoHash = "sha256-iJB+7+1tFT/tKvXlxaaW3QJHjWNZmCVIEXwtrSei/Do=";
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {

```suggestion
  meta = {
```

https://github.com/NixOS/nixpkgs/issues/208242
