From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Tue, 12 Nov 2024 06:17:18 +0000
Message-ID: <342877.c2469694944@nixpkgs.nixlore.dev>
In-Reply-To: <342877@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#issuecomment-2469694944
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limo has been updated to 1.0.8.2

All I had to do was change this in an overlay to update it:

```nix
src = prev.fetchFromGitHub {
    owner = "limo-app";
    repo = "limo";
    rev = "v1.0.8.2";
    hash = "sha256-6rv1IjWb/nrymd57CtrlAjX2KfMYlYNnfiodiRAJ1Ok=";
};

postInstall = '''';

cmakeFlags = old.cmakeFlags ++ [
    "-DLIMO_INSTALL_PREFIX=${placeholder "out"}"
];
```
