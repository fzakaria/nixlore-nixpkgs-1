From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 21 Apr 2025 03:54:55 +0000
Message-ID: <393359.c2817574667@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2817574667
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add a release note for this, or perhaps `ollama_0_5_4`?

A release note is probably a good idea, but I don't personally think it's worth keeping an old version of ollama around in Nixpkgs just for a change in modelfile format. Ollama is unstable software (version `0.x.y`), so breaking changes like this are going to happen sometimes.

Additional elaboration/rambling
@ShamrockLee Are you proposing to keep the older version around temporarily or permanently? If temporarily, it's merely postponing the eventual (porting file formats). If permanently, then old versions may start to accumulate. Should old versions of ollama be added to Nixpkgs for every breaking change?

Generally, Nixpkgs only keeps multiple versions of the same package occasionally, particularly when the different versions are all in widespread use (postgres, gtk, python, etc). If a particular user really needs an older version of an arbitrary package, the solution is usually to import an older version of Nixpkgs (with an additional flake input or channel) just for the specific packages that are needed.

I've never used this feature, though, so maybe I simply don't understand how impactful this change is.
