From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: add `autoPatchElfHook` for venmic module
Date: Tue, 18 Mar 2025 03:44:12 +0000
Message-ID: <388827.c2731534206@nixpkgs.nixlore.dev>
In-Reply-To: <388827@nixpkgs.nixlore.dev>
References: <388827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388827#issuecomment-2731534206
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I mean `autoPatchelfHook` is not preferable, what about creating a separate drv for venmic then copying it to there, it would remove the need for `autoPatchelfHook` right?
> > > 
> > > 
> > > True, but the binaries for the `venmic` executables are already in there, so it can save effort for now.
> > > I'll look into making a `venmic` drv tonight, but taking a cursory look, making a build with Nix is kind of cursed already, since when building, cmake-js tries to fetch stuff with the network by default.
> > 
> > 
> > Hmm, is there an offline flag of some kind?
> 
> Not as far as I know of. Since this uses CPM under the hood, it ends up using FetchContent at some point and we'd probably have to generate a FOD for the repos that are being fetched, which sucks. See relevant code: https://github.com/Vencord/venmic/blob/5481a9277da95656c79ae69c4ea1146ce10cc2d7/CMakeLists.txt#L88-L121
> 
> I attempted to fetch the CPM code itself and was successful (see code below), but any further past this when running `pnpm install` inside the `buildPhase` fails completely due to trying to fetch the files. This is an incomplete derivation btw, just me experimenting and realizing that it will always try to fetch the Git repos mentioned as part of the build process.
> 
> ```nix
> {
>   stdenv,
>   fetchFromGitHub,
>   pnpm,
>   cmake,
>   cpm-cmake
> }:
> 
> stdenv.mkDerivation (finalAttrs: {
>   pname = "venmic";
>   version = "6.1.0";
> 
>   src = fetchFromGitHub {
>     owner = "Vencord";
>     repo = "venmic";
>     rev = "v${finalAttrs.version}";
>     hash = "sha256-0UP8a2bfhWGsB2Lg/GeIBu4zw1zHnXbitT8vU+DLeEY=";
>   };
> 
>   postPatch = ''
>     install -D ${cpm-cmake}/share/cpm/CPM.cmake ./build/CPM.cmake
> 
>     substituteInPlace CMakeLists.txt \
>       --replace-fail 'cmake/cpm.cmake' './build/CPM.cmake'
>   '';
> 
>   nativeBuildInputs = [
>     pnpm.configHook
>     cmake
>   ];
> 
>   pnpmDeps = pnpm.fetchDeps {
>     inherit (finalAttrs) pname version src;
>     hash = "sha256-3LKQcFzYoNAEmcu3YVEcuwSNZTimGooSKwzmGWK1txk=";
>   };
> 
>   preBuild = ''
>     # don't fetch node headers
>     substituteInPlace node_modules/cmake-js/lib/dist.js \
>       --replace-fail '!this.downloaded' 'false'
>   '';
> 
>   buildPhase = ''
>     runHook preBuild
> 
>     pnpm install
> 
>     runHook postBuild
>   '';
> })
> ```

Can one just package those deps and then use them in the drv? `tl-expected`, `range-v3`, ` glaze`, and `spdlog` are already packaged leaving just `rohrkabel` and `channel` needing to be packaged.
