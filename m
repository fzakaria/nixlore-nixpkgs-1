From: "kjhoerr" <kjhoerr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: power-profiles-daemon 0.13 -> 0.20
Date: Fri, 16 Feb 2024 01:58:13 +0000
Message-ID: <289019.c1947641762@nixpkgs.nixlore.dev>
In-Reply-To: <289019@nixpkgs.nixlore.dev>
References: <289019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289019#issuecomment-1947641762
X-GitHub-Login: kjhoerr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like in addition to the new build dependency, the integration tests invoke `src/powerprofilesctl` (see: [`tool_path`](https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/blame/0.20/tests/integration_test.py?page=2#L1865) and usage) which needs to be included in the `postPatch` for the power-profiles-daemon package spec alongside the two test files. Doing this local override fixed it for me:

```nix
(final: prev: {
  power-profiles-daemon = prev.power-profiles-daemon.overrideAttrs(old: {
    version = "0.20";
    nativeBuildInputs = prev.power-profiles-daemon.nativeBuildInputs ++ [ pkgs.argparse-manpage ];
    src = prev.fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "upower";
      repo = "power-profiles-daemon";
      rev = "0.20";
      sha256 = "sha256-8wSRPR/1ELcsZ9K3LvSNlPcJvxRhb/LRjTIxKtdQlCA=";
    };
    postPatch = ''
      patchShebangs --build \
        src/powerprofilesctl \
        tests/integration-test.py \
        tests/unittest_inspector.py
    '';
  });
})
```
