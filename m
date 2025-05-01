From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix checks by limiting build cores
Date: Thu, 01 May 2025 07:45:56 +0000
Message-ID: <403237.rc2069945922@nixpkgs.nixlore.dev>
In-Reply-To: <403237.patch.f2948ee47917@nixpkgs.nixlore.dev>
References: <403237@nixpkgs.nixlore.dev> <403237.patch.f2948ee47917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403237#discussion_r2069945922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -450,6 +450,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    preInstallCheck =
>      ''
> +      if ((NIX_BUILD_CORES > 32)); then

```suggestion
      # Some tests break with high concurrency: https://github.com/NixOS/nixpkgs/pull/403237
      if ((NIX_BUILD_CORES > 32)); then
```
