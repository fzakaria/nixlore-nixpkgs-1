From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(node-packages): verdaccio
Date: Mon, 24 Nov 2025 09:59:59 +0000
Message-ID: <398441.c3569866509@nixpkgs.nixlore.dev>
In-Reply-To: <398441@nixpkgs.nixlore.dev>
References: <398441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398441#issuecomment-3569866509
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found how to do it:

With such a define for packaging the plugin:

```nix
{
  buildNpmPackage,
  fetchFromGitHub,
  lib,
}:
buildNpmPackage (finalAttrs: rec {
  pname = "verdaccio-openid-connect";
  version = "3.0.0";

  src = fetchFromGitHub {
    owner = "deeplay-io";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-B8CKPU/eDI5pF9PHUyS/fSC7JnZlYJgGx7aZUpFbBRQ=";
  };

  npmDepsHash = "sha256-PxKxZsDj7X4vnAy2V20j51AAgfSXG++SB8crbrz8Pnk=";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/${finalAttrs.pname}
    cp package.json $out/${finalAttrs.pname}
    cp -r lib $out/${finalAttrs.pname}/lib
    cp -r node_modules $out/${finalAttrs.pname}/node_modules

    runHook postInstall
  '';

  meta = {
    description = "Verdaccio authentication plugin for OpenID Connect.";
    longDescription = ''
      Verdaccio authentication plugin for OpenID Connect. When installed, npm login --registry ... command will open the browser to start login flow.
    '';
    homepage = "https://github.com/deeplay-io/verdaccio-openid-connect";
    license = lib.licenses.mit;
  };
})
```

I just needed to add:
```nix
services.verdaccio.settings = {
  plugins = pkgs.symlinkJoin {
    name = "verdaccio-plugins";
    paths = [
      pkgs.verdaccio-openid-connect
    ];
  };
};
```

Then I could use the plugin as such:
```nix
services.verdaccio.settings = {
  auth.openid-connect = {
      publicUrl = "https://verdaccio.wedo.dev";
      # redisUri: redis
      # redis or fs:
      fsSessionStorePath = "/tmp";
      fsTokenStorePath = "/tmp";
      issuer = "...";
      clientId = "...";
      scope = "openid profile email offline_access";
      usernameClaim = "preferred_username";
      rolesClaim = "roles";
  };
};
```
