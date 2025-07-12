From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 11:45:51 +0000
Message-ID: <424558.c3065118947@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065118947
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm referring to the fact that if my nix code is handed a value that looks like a derivation by someone else's nix code, there's no way to find out whether I should call `${foo}` or `${lib.getExe foo}` to "run the thing."

My opinion here is that `lib.getExe` should "run the thing" in every case where there's a clear definition of that. But even if `lib.getExe` doesn't do it, it should be *possible*. Right now it isn't, without IFD.
