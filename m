From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid include path with rapidcheck+cmake
Date: Sat, 15 Nov 2025 16:51:19 +0000
Message-ID: <296348.c3536667395@nixpkgs.nixlore.dev>
In-Reply-To: <296348@nixpkgs.nixlore.dev>
References: <296348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296348#issuecomment-3536667395
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround for this, to other intrepid googlers, is to depend on:
```nix
    # Workaround https://github.com/NixOS/nixpkgs/issues/296348
    (rapidcheck.overrideDerivation (oldAttrs: {
      postFixup = ''
        cp -r "$out/share" $dev
      '';
    })).dev
```
which is non-ideal, but makes builds depending on rapidcheck function
