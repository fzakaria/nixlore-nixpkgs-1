From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Tue, 18 Mar 2025 18:10:16 +0000
Message-ID: <384323.c2734283892@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2734283892
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jchv

That looks good so far and thanks a ton for catching that FOD error, I just have a few suggestions:

- Using  [`writeShellApplication`](https://ryantm.github.io/nixpkgs/builders/trivial-builders/#trivial-builder-writeShellApplication) which includes all the necessary safeguards automatically. 

```nix
  passthru = {
    updateScript = lib.getExe (writeShellApplication {
      name = "ruffle-update";
      runtimeInputs = [
        curl
        jq
        nix-update
      ];
      text = ''
        version="$( \
          curl https://api.github.com/repos/ruffle-rs/ruffle/releases?per_page=1 | \
          jq -r ".[0].tag_name" \
        )"
        exec nix-update --version "0-$version" ruffle
      '';
    });
  };
```

- Also we'd likely want to update the numeric prefix with each revision of ruffle so that `nix-env` can figure out which version is newer. I don't know how we would translate that easily into the nix-update script (especially if it runs multiple times and updates the numeric prefix each time in a single pr). 

Otherwise we can use this snippet to handle cases of numeric-prefixes of any number of digits.
```nix
 builtins.concatStringsSep "-" (lib.sublist 1 4 (lib.splitString "-" "XYZ-nightly-YYYY-MM-DD"))
```
