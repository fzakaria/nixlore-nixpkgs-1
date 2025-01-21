From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Gem5
Date: Tue, 21 Jan 2025 19:54:04 +0000
Message-ID: <348629.c2605612677@nixpkgs.nixlore.dev>
In-Reply-To: <348629@nixpkgs.nixlore.dev>
References: <348629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348629#issuecomment-2605612677
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's M5ops:

```nix
{ fetchFromGitHub
, glibc
, isa ? "x86"
, lib
, pkg-config
, scons
, stdenv
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "m5-${isa}";
  version = "24.1.0.1";

  src = fetchFromGitHub {
    owner = "gem5";
    repo = "gem5";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Q7+LuCGUINvsuF7GyiEC7/veADTVi1FpkUXajl2TDkA=";
  };

  nativeBuildInputs = [ pkg-config scons ];

  buildInputs = [ glibc.static ];

  sourceRoot = "source/util/m5";

  buildFlags = [ "build/${isa}/out/m5" ];

  enableParallelBuilding = true;

  postPatch = ''
    substituteInPlace SConstruct \
      --replace-fail "Environment()" "Environment(ENV=os.environ)"
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib
    cp build/${isa}/out/libm5.a $out/lib/

    runHook postInstall
  '';

  meta = {
    homepage = "https://www.gem5.org/";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
  };
})
```

I'll try to clean everything up and put it into a pull request sometime soon.
