From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 10:56:48 +0000
Message-ID: <424558.c3065064603@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065064603
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This becomes worthwhile when the code calling `lib.getExe` is separate from the code calling `pkgs.writeScript` or the like. One side is using `lib.getExe` to normalize an unknown value usefully, but the other side knows there's no reason to be using the `*Bin` variant because this *isn't* going into `environment.systemPackages` or the like (In my case, because it's going into the `program` attr of a flake's `app`). Of course, using a `*Bin` variant anyway is a serviceable workaround, but this avoids an unintuitive hiccup.
