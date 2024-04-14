From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castero: init at 0.9.5
Date: Sun, 14 Apr 2024 07:05:25 +0000
Message-ID: <303771.c2053938933@nixpkgs.nixlore.dev>
In-Reply-To: <303771@nixpkgs.nixlore.dev>
References: <303771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303771#issuecomment-2053938933
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this way nobody is able to overwrite the `propagatedBuildInputs` or `nativeBuildInputs` here, right? At least not without a lot of hassle? 🤔

you can ~~easily~~ overwrite them, eg `overrideAttrs`

you can see that this derivation is using
`python3.pkgs.buildPythonApplication`

`buildPythonApplication` doesn't expose `propagatedBuild` inputs of self, so you can be added to `buildInputs` of other derivations without polluting `PYTHOH_PATH`, eg this is only intended to be interacted as an executable
