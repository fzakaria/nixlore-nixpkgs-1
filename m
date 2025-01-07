From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tilda
Date: Tue, 07 Jan 2025 03:18:55 +0000
Message-ID: <371623.c2574314885@nixpkgs.nixlore.dev>
In-Reply-To: <371623@nixpkgs.nixlore.dev>
References: <371623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371623#issuecomment-2574314885
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I was able to successfully build it with the following overlay:
```nix
  tilda = prev.tilda.overrideAttrs (finalAttrs: prevAttrs: {
    postPatch = (prevAttrs.postPatch or "") + ''
      sed -i \
        "1i #define _POSIX_C_SOURCE 2" \
        src/tilda-lock-files.c
    '';
  });
```
