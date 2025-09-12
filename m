From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.12.14 -> 1.0.4
Date: Fri, 12 Sep 2025 10:46:47 +0000
Message-ID: <425108.rc2343823365@nixpkgs.nixlore.dev>
In-Reply-To: <425108.patch.914a3a6a1024@nixpkgs.nixlore.dev>
References: <425108@nixpkgs.nixlore.dev> <425108.patch.914a3a6a1024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425108#discussion_r2343823365
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
> @@ -1,21 +1,29 @@
> [...]
> +    fetchurl {
> +      url = "https://repo1.maven.org/maven2/com/lihaoyi/mill-dist-${source.artifact-suffix}/${finalAttrs.version}/mill-dist-${source.artifact-suffix}-${finalAttrs.version}.exe";
> +      inherit (source) hash;
> +    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ zlib ];
> +  nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenvNoCC.isLinux autoPatchelfHook;

```suggestion
  nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
```
