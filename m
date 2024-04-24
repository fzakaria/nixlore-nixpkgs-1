From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cert-viewer: use build-time version to generate manpage
Date: Wed, 24 Apr 2024 19:59:17 +0000
Message-ID: <306620.c2075738011@nixpkgs.nixlore.dev>
In-Reply-To: <306620@nixpkgs.nixlore.dev>
References: <306620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306620#issuecomment-2075738011
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively:

```nix
  postInstall =
    let
      prog =
        if stdenv.buildPlatform.canExecute stdenv.hostPlatform
        then "$out/bin/cert-viewer"
        else lib.getExe buildPackages.cert-viewer;
    in
      ''
        ${prog} --help-man > cert-viewer.1
        installManPage cert-viewer.1
      '';
```
