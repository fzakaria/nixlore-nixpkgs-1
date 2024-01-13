From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.2.13 -> 1.3.0
Date: Sat, 13 Jan 2024 09:49:26 +0000
Message-ID: <279502.c1890398170@nixpkgs.nixlore.dev>
In-Reply-To: <279502@nixpkgs.nixlore.dev>
References: <279502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279502#issuecomment-1890398170
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the GPU support to work, I think this is what should be added to the derivation.
```nix
  nativeBuildInputs = [
    addOpenGLRunpath
  ];

  postFixup = ''
    addOpenGLRunPath $out/bin/btop
  '';
```

That at least makes it work on my system with an Nvidia GPU.  I don't have a machine with an AMD to test this on.
