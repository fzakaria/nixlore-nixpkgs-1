From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: 25.2.21 -> 25.7.26
Date: Mon, 28 Jul 2025 21:24:37 +0000
Message-ID: <391011.c3129929256@nixpkgs.nixlore.dev>
In-Reply-To: <391011@nixpkgs.nixlore.dev>
References: <391011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391011#issuecomment-3129929256
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao can we get this merged? 25.2.21 -> 25.7.26 contains important [reality fix](https://github.com/XTLS/Xray-core/releases/tag/v25.6.8) 
I have been using 25.7.26 with no issues as overlay (same hashes)
```
  (final: prev: {
    xray = prev.xray.overrideAttrs (
        finalAttrs: previousAttrs: {
          version = "git";
          src = prev.fetchFromGitHub {
            inherit (previousAttrs.src) owner repo;
            rev = "b6b51c51c8d30d51551f631c937e36173c14a2df";
            hash = "sha256-oPB4OngMDUk+HURDoUhIZ6SGQ0gII740PjgjP2fUK/k=";
          };
          vendorHash = "sha256-AmY9q0I0S7Xki9mgCJn/nV4Y9Ra6MDgnma2iPnoWQhg=";
        }
      );
  })
```
