From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Mon, 13 May 2024 06:41:26 +0000
Message-ID: <286496.c2106768446@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#issuecomment-2106768446
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edmundmiller Based on your PR, I currently use version 2.13.1 of `nf-core` and have updated my permission fix. Maybe you could integrate this? (Since this is a version bump, maybe a follow-up PR would be better ?). Compared to 2.12.1 the pipeline template has greatly changed.

```nix
  nf-core = pkgs-nf-core-2.nf-core.overrideAttrs (finalAttrs: previousAttrs: rec { # pkgs-nf-core-2 points to this PR
    version = "2.13.1";

    src = fetchFromGitHub {
      owner = "nf-core";
      repo = "tools";
      rev = version;
      hash = "sha256-Wda1dmc7FDgjXIuGdLFqlkuvMU+jUVzoEh2SDWGfOAY=";
    };

    postPatch = ''
      # https://github.com/nf-core/tools/blob/master/nf_core/create.py#L345-L347
      sed -i "/# Mirror file permissions/,+2d" nf_core/create.py
      # https://github.com/nf-core/tools/blob/9eac5e9b33a4b86a5228e950a8c8fd16765f4a85/nf_core/components/create.py#L285-L289
      sed -i "/# Mirror file permissions/,+4d" nf_core/components/create.py
    '';
  });
```
