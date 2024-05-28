From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Tue, 28 May 2024 20:18:20 +0000
Message-ID: <297590.c2136036766@nixpkgs.nixlore.dev>
In-Reply-To: <297590@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#issuecomment-2136036766
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering is this PR mainly pending resolving the conflicts?
> @breakds 

Pretty much, the PR stalled after the hooks were moved from `cudaPackages` to the top-level. We'd have to start over. But also, the fix to the pytorch problem specifically amounts to adding `"${lib.getLib cudaPackages.cuda_nvrtc}/lib"` to the RUNPATHs, that can be temporarily hacked in without touching `autoFixElfFiles` or anything...

EDIT: I'm also getting more skeptical about the bash approach, maybe we should've gone with e.g. `python3Minimal` (or `perl`, whatever is cheaper to bootstrap)
