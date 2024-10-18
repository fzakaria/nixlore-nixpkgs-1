From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] angular-language-server: init at 18.2.0
Date: Fri, 18 Oct 2024 18:24:29 +0000
Message-ID: <349521.c2423011421@nixpkgs.nixlore.dev>
In-Reply-To: <349521@nixpkgs.nixlore.dev>
References: <349521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349521#issuecomment-2423011421
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about bazel too, but I think you should be able to use `buildBazelPackage` in conjunction with the yarnHooks:

```nix
buildBazelPackage rec {
  pname = "angular-language-server";
  version = "18.2.0";

  src = fetchFromGitHub {
    owner = "angular";
    repo = "vscode-ng-language-service";
    rev = "refs/tags/v${version}";
    hash = "sha256-9+WWKvy/Vu4k0BzJwPEme+9+eDPI1QP0+Ds1CbErCN8=";
  };

  # yarn
  offlineCache = fetchYarnDeps {
    yarnLock = src + "/yarn.lock";
    hash = "sha256-N0N0XbNQRN7SHkilzo/xNlmn9U/T/WL5x8ttTqUmXl0=";
  };

  # bazel
  fetchAttrs.hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

  nativeBuildInputs = [
    yarnConfigHook
    typescript
  ];

  bazel = bazel_5;

  buildAttrs.preBuild = ''
    tsc ....
  '';
  };
}
```
