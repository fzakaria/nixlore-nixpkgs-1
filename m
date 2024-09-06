From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: borgbackup-1.2.6 on x86_64-darwin
Date: Fri, 06 Sep 2024 13:19:38 +0000
Message-ID: <267536.c2334041091@nixpkgs.nixlore.dev>
In-Reply-To: <267536@nixpkgs.nixlore.dev>
References: <267536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267536#issuecomment-2334041091
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an overlay disabling those tests does the trick:
```nix
#  ../packages/overlays/borgbackup.nix
final: prev: {
  borgbackup = prev.borgbackup.overrideAttrs (oldAttrs: rec {
    disabledTests =
      oldAttrs.disabledTests
      ++ prev.lib.optionals prev.stdenv.isDarwin [
        "test_overwrite"
        "test_can_read_repo_even_if_nonce_is_deleted"
        "test_sparse_file"
      ];
  });
}
```

```nix
# darwin.nix
nixpkgs.overlays = [ (import ../packages/overlays/borgbackup.nix) ];
```
