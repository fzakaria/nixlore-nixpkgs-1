From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Thu, 18 Dec 2025 16:09:23 +0000
Message-ID: <412768.c3671019756@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3671019756
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azuwis I think your example shows that `versionCheckProgram` should have a `NIX_MAIN_PROGRAM` at all, but instead expect something like a bash array `expectPrograms`; `mkDerivation` could then pre-initialize, conditional on `elem "bin" outputs`, `expectPrograms = [ pname ]`, and `meta.mainProgram = head expectPrograms`; `sbom4files` would set `expectPrograms = [ "expect4files" "expect4dot" ]`. Derivations that wish to opt-out set `expectPrograms = [ ]`


EDIT: Ah, I was mistaken, there's no `"sbom4files"` executable, and the python package's `mainProgram` is unset. The argument remains though
