From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Thu, 31 Jul 2025 17:15:40 +0000
Message-ID: <335682.c3140753886@nixpkgs.nixlore.dev>
In-Reply-To: <335682@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#issuecomment-3140753886
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split the source-independent `cmakeDefaultFlags` and define it directly at the beginning of `setup-hook.sh`. The source-dependent `-DCMAKE_INSTALL_DOCDIR` is added inside `cmakeConfigurePhase`, but the logic to parse `shareDocName` from `cmakeLists.txt` is split out as a Bash function `parseShareDocName`.

@wolfgangwalther @AndersonTorres How do you fell about the new implementation? I could roll back to the previous one if the latter is preferred.
