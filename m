From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steampipe
Date: Tue, 26 Mar 2024 08:54:08 +0000
Message-ID: <299117.c2019855770@nixpkgs.nixlore.dev>
In-Reply-To: <299117@nixpkgs.nixlore.dev>
References: <299117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299117#issuecomment-2019855770
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the `vendorHash` is invalid:

```
error: build of '/nix/store/pv2fvwlbasy72fncs4csih23m6rqyvbw-steampipe-0.22.1-go-modules.drv' on 'ssh://anthonyroussel@darwin-build-box.nix-community.org' failed: hash mismatch in fixed-output derivation '/nix/store/pv2fvwlbasy72fncs4csih23m6rqyvbw-steampipe-0.22.1-go-modules.drv':
         specified: sha256-jC77z/1EerJSMK75np9R5kX+cLzTh55cFFlliAXASEw=
            got:    sha256-U0BeGCRLjL56ZmVKcKqrrPTCXpShJzJq5/wnXDKax6g=
error: builder for '/nix/store/pv2fvwlbasy72fncs4csih23m6rqyvbw-steampipe-0.22.1-go-modules.drv' failed with exit code 1;
```

I’ll open a PR to fix this.
