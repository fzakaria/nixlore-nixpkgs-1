From: "mitchallain" <mitchallain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Tue, 03 Dec 2024 18:52:07 +0000
Message-ID: <330751.c2515341365@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2515341365
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. I believe [systemd's derivation](https://github.com/NixOS/nixpkgs/blob/fdd294bc8fb594b6f9f5978671421f5647a47c65/pkgs/os-specific/linux/systemd/default.nix#L657-L659) makes use of `set +e; ...; set -e` to mask possible errors in the configure phase. This approach is caught by the new ERR trap handler introduced in this PR and causes config phase to return non-zero.

I'm not sure how widespread this pattern is (set +e), but a packaging fix which preserves this PR would be to use the more common `|| true` idiom for bash commands that may fail.

Happy to discuss alternatives if this PR is going to generate an untenable number of packaging fixes. (e.g., adding another alias to use in devshell with the ERR trap behavior, `runPhase2`)
