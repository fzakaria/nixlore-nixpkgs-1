From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver fails to build
Date: Fri, 01 Dec 2023 19:16:58 +0000
Message-ID: <271035.c1836643680@nixpkgs.nixlore.dev>
In-Reply-To: <271035@nixpkgs.nixlore.dev>
References: <271035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271035#issuecomment-1836643680
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heureka. That seems to have been the cause of the problems. I have not done a complete rebuild yet but `nix build nixpkgs#pkgsi686Linux.nvidia-vaapi-driver --print-build-logs`now worked.
I know this is not really an issue anymore now and that was a problem on my system but I am trying to understand what happened.
How can those changes occur (having run `nix store verify --all` it showed numerous modifications)? Will update on the complete system rebuild but I guess the issue can be closed afterwards.
Thank you very much for the help!.

EDIT:
I can confirm that after manually doing `nix store repair <path>` (`nix store repair --all` did not work) for all packages that were returned as corrupted by `nix store verify --all` (it were more than 40 in total) the build worked again. So thank you again very much for the help.
