From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: fix build with GCC 14
Date: Fri, 06 Dec 2024 20:59:49 +0000
Message-ID: <362194.c2524166295@nixpkgs.nixlore.dev>
In-Reply-To: <362194@nixpkgs.nixlore.dev>
References: <362194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362194#issuecomment-2524166295
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can happily confirm that `super-slicer-beta` builds again and works correctly.

I've found that the `postInstall` is also incorrect for super-slicer packages. It should be as below, otherwise the OCCTWrapper.so that is output to the `bin` directory will fail to load. This is done in the original prusa-slicer derivation but `postInstall` is set to `null` in super-slicer. 
```nix
    postInstall = ''
      mkdir -p "$out/lib"
      mv -v $out/bin/*.so $out/lib/
    '';
```

I'd submit a PR for this but given the build is currently broken I'll hold off until this PR is merged.
