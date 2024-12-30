From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Mon, 30 Dec 2024 10:26:03 +0000
Message-ID: <278925.c2565291481@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-2565291481
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I'm in the wrong issue, but I thought it might fit:

When I compare the dependencies of an `emacsPackages` based on melpa, that package has very few dependencies, excluding Emacs itself. When I look at the dependencies of an `emacsPackages` based on elpa, it has a ton, mainly due to including Emacs itself.
Would that also be addressed in this change or should I open a new issue?

(Comparing `emacsPackages.dash` (MELPA) to `emacsPackages.map` (ELPA) gives:
```
nix path-info -hS -r /nix/store/cynd9bywjqx2bng1mamna6wmhhpcqmb2-emacs-map-3.3.1 | tail -1
/nix/store/cynd9bywjqx2bng1mamna6wmhhpcqmb2-emacs-map-3.3.1                              967.9 MiB

nix path-info -hS -r /nix/store/ri0h22fhs5shl0ffvyd357yq3q3yb09w-emacs-dash-20240103.1301 | tail -1
/nix/store/ri0h22fhs5shl0ffvyd357yq3q3yb09w-emacs-dash-20240103.1301      31.8 MiB
```
