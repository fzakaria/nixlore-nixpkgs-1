From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Sat, 14 Sep 2024 02:06:42 +0000
Message-ID: <341656.rc1759641873@nixpkgs.nixlore.dev>
In-Reply-To: <341656@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#discussion_r1759641873
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

There are errors in the CI:
```
Error: error ("Can't read whole string")
  error("Can't read whole string")
  package-read-from-string("((emacs \"26.1\") (compat \"30.0.0.0\"))")
```
Similar errors occur in emacs-overlay's hydra: https://hydra.nix-community.org/eval/64935?filter=aarch64-linux.unstable.packages-unstable.&compare=64902&full=

However, I cannot reproduce that.  `(package-read-from-string "((emacs \"26.1\") (compat \"30.0.0.0\"))")` evals without an issue in my locally built Emacs 30.
