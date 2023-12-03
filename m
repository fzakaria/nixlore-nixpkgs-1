From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: add option to build with Python binding
Date: Sun, 03 Dec 2023 13:23:59 +0000
Message-ID: <271233.c1837479864@nixpkgs.nixlore.dev>
In-Reply-To: <271233@nixpkgs.nixlore.dev>
References: <271233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271233#issuecomment-1837479864
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A guess as to the why: The plugins use `yosys-config` to get the right compiler/linker flags, but this now includes `-lboost_python311` etc. for the linker without the corresponding dependency being in `buildInputs`.

@thoughtpolice What do you propose? Should we have a passthrough attribute on the Yosys derivation which lists the build inputs for any plugins?
