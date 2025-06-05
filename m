From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Thu, 05 Jun 2025 00:26:58 +0000
Message-ID: <409075.c2942187567@nixpkgs.nixlore.dev>
In-Reply-To: <409075@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#issuecomment-2942187567
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the following needs to be added or Ctrl+F doesn't work ("This operation requires the ICU library"):
```nix
  nativeBuildInputs = [
    makeWrapper
  ];

  postInstall = ''
    wrapProgram $out/bin/edit \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ icu ]}
  '';

```
