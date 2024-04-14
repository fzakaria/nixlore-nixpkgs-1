From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-12
Date: Sun, 14 Apr 2024 15:17:04 +0000
Message-ID: <303527.c2054094708@nixpkgs.nixlore.dev>
In-Reply-To: <303527@nixpkgs.nixlore.dev>
References: <303527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303527#issuecomment-2054094708
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of python regressions.  First quick triage of the worst (by job count):

- [x] `python312Packages.sphinx` (all platforms; 3.11 looks OK; thousands of builds blocked by this)
  https://hydra.nixos.org/build/256095265
- [x] `python3Packages.traitlets` (all platforms; both pythons; thousands of builds blocked by this)
  https://hydra.nixos.org/build/256120930
- [x] `python312Packages.exceptiongroup` (all platforms; 3.11 looks OK; hundreds of builds blocked by this)
  https://hydra.nixos.org/build/256125096
- [x] `python3Packages.toolz` (all platforms; both pythons; hundreds of builds blocked by this)
  https://hydra.nixos.org/build/256084532
  see [below](#issuecomment-2056400406)
- [x] `python3Packages.django`
  see separate issue #304339
