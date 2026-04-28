From: "BBArikL" <BBArikL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openldap: test failure on darwin x86_64
Date: Tue, 28 Apr 2026 03:07:37 +0000
Message-ID: <372569.c4332084639@nixpkgs.nixlore.dev>
In-Reply-To: <372569@nixpkgs.nixlore.dev>
References: <372569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372569#issuecomment-4332084639
X-GitHub-Login: BBArikL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issues on my system today. I simply disabled the tests, but openldap is clearly broken in lots of ways if they have so many problems with their test suites.

```nix
nixpkgs = {
    config = {
      # ....
      packageOverrides = pkgs: {
        openldap = pkgs.openldap.overrideAttrs {
          finalAttrs: previousAttrs: {
            doCheck = false;
          }
        );
      };
    };
  };
```
