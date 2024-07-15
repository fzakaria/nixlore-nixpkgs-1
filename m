From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: write content hash in fetchNuget
Date: Mon, 15 Jul 2024 21:01:40 +0000
Message-ID: <327475.rc1678389610@nixpkgs.nixlore.dev>
In-Reply-To: <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
References: <327475@nixpkgs.nixlore.dev> <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327475#discussion_r1678389610
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -2,7 +2,8 @@
>  { name, nugetDeps ? import sourceFile, sourceFile ? null }:
>  linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
>    fetchNuGet = { pname, version, sha256 ? "", hash ? ""
> -    , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}" }:
> +    , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}"
> +    , ... }:

Note that we're not consuming the new field yet.
