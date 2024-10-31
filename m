From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: only load openjfx on linux
Date: Thu, 31 Oct 2024 13:14:25 +0000
Message-ID: <311806.rc1824435704@nixpkgs.nixlore.dev>
In-Reply-To: <311806.patch.1aa088ccfa51@nixpkgs.nixlore.dev>
References: <311806@nixpkgs.nixlore.dev> <311806.patch.1aa088ccfa51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311806#discussion_r1824435704
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -16,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ jdk openjfx ];
> +  buildInputs = [ jdk ] ++ lib.optional (stdenv.isLinux) openjfx22;

```suggestion
  buildInputs = [ jdk ] ++ lib.optional (stdenv.hostPlatform.isLinux) openjfx22;
```
