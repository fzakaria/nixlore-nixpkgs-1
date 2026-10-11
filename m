From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpm: init at 2.15.0
Date: Sun, 11 Oct 2026 12:57:30 +0000
Message-ID: <413778.c6109260741@nixpkgs.nixlore.dev>
In-Reply-To: <413778@nixpkgs.nixlore.dev>
References: <413778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413778#issuecomment-6109260741
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picking this back up: the upstream blocker (pathintegral-institute/mcpm.sh#274) was merged and released in v2.12.0, so this now packages the latest v2.15.0, split into three commits (two new Python packages + mcpm itself).

- v2 depends on fastmcp, inquirerpy and rich-gradient. fastmcp and inquirerpy are already in nixpkgs; rich-gradient (plus its rich-color-ext dep) is packaged here.
- Upstream pins `pydantic <2.12.0` and `fastmcp ==2.13.0`; both are relaxed against nixpkgs' pydantic 2.13 / fastmcp 3.4. The APIs mcpm uses (`FastMCP.as_proxy`, `MCPConfig`, middleware hooks, `get_http_headers`) are unchanged in fastmcp 3.x — guarded by `pythonImportsCheck = [ "mcpm.cli" ]` (which imports the whole command graph including the fastmcp integration) and verified at runtime by assembling a proxy with MCPM's middleware. `as_proxy` is soft-deprecated in 3.x but works fine; upstream will presumably migrate to `create_proxy` eventually.
- Tested on x86_64-linux: `nix build` on current master builds mcpm and both new packages; `mcpm --version` and `mcpm doctor` run correctly.

cc @JuliusFreudenberger @Aleksanaa — previous review feedback was against 1.13.1, so a re-review would be appreciated.
