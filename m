From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcaselector: move makeWrapper to preFixup
Date: Sat, 15 Jun 2024 15:34:20 +0000
Message-ID: <320069.c2169919511@nixpkgs.nixlore.dev>
In-Reply-To: <320069@nixpkgs.nixlore.dev>
References: <320069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320069#issuecomment-2169919511
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems clunky, can we not use `fixupPhase` to do the wrapping instead? The hook is already implicitly run prior to fixup:
> 
> https://github.com/NixOS/nixpkgs/blob/0538b69494d17c75765b5096c4f9d94825fa4ace/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L37
> 
> Besides, the fixup phase is meant for such wrapping.

Would that not incur double wrapping? Aleksanaa had raised concerns on the previous PR about avoiding that, as it is also clunky. Is there a solution that makes use of `fixupPhase` and also avoids double wrapping?

We are already making a wrapper in the `installPhase`, and moving that to the `fixupPhase` would not be appropriate I think. So the `fixupPhase` would have to fix the wrapper already made in the `installPhase`.
