From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Tue, 19 Aug 2025 09:46:59 +0000
Message-ID: <423933.c3200031420@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3200031420
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Looks like stage 2 is failing to load modules properly or something. Which led me to these lines, which look wrong: https://github.com/NixOS/nixpkgs/blob/722a2352cdcd5174b597ec0617aab77763333b23/pkgs/build-support/vm/default.nix#L214-L222

It should be setting `MODULE_DIR` to `getOutput "modules" kernel`, not `kernel`. Or really, it would probably be an upgrade to have it point to `modulesClosure`.
