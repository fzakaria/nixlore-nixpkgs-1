From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wireguird
Date: Fri, 15 Dec 2023 16:52:33 +0000
Message-ID: <264195.c1858179364@nixpkgs.nixlore.dev>
In-Reply-To: <264195@nixpkgs.nixlore.dev>
References: <264195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264195#issuecomment-1858179364
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib
, buildGoModule
, fetchFromGitHub
, pkg-config
, wrapGAppsHook
, wireguard-tools
, libayatana-appindicator
}:

buildGoModule rec {
  pname = "wireguird";
  version = "1.1.0";

  src = fetchFromGitHub {
    owner = "UnnoTed";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-iv0/HSu/6IOVmRZcyCazLdJyyBsu5PyTajLubk0speI=";
  };

  proxyVendor = true;

  vendorHash = "sha256-C6LjObEa/5NiGtOqoGjwi4WdL7EjrOnROVL6V7dgx/M=";

  postPatch = ''
    go mod edit -go 1.20
  '';

  preBuild = ''
    go mod tidy
  '';

  nativeBuildInputs = [
    pkg-config
    wrapGAppsHook
  ];

  buildInputs = [
    wireguard-tools
    libayatana-appindicator
  ];
}
```

Feel free to submit yourself. I'm not in favor of a program that needs root to start (instead of only requiring it when needed)
