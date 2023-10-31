From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget: allow aarch64-linux and darwin builds
Date: Tue, 31 Oct 2023 20:35:18 +0000
Message-ID: <264619.rc1378137814@nixpkgs.nixlore.dev>
In-Reply-To: <264619.patch.a249a7617340@nixpkgs.nixlore.dev>
References: <264619@nixpkgs.nixlore.dev> <264619.patch.a249a7617340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264619#discussion_r1378137814
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget/package.nix b/pkgs/by-name/nu/nuget/package.nix
> @@ -45,6 +45,6 @@ stdenv.mkDerivation (attrs: {
>      license = licenses.mit;
>      sourceProvenance = [ sourceTypes.binaryBytecode ];
>      maintainers = [ maintainers.mdarocha ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

At this stage I'll just do

```suggestion
    inherit (mono.meta) platforms;
```
