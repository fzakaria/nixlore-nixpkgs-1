From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Fri, 26 Jun 2026 09:17:31 +0000
Message-ID: <399463.c4808204437@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#issuecomment-4808204437
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a reason you extract it from the RPM?
> 
> We mainly have RockyLinux hosts monitored by CheckMK and wanted to ensure parity with their agents. The initial rpm source was also our own CheckMK instance and not upstream (to enable agent bakery integrations, however we don't have a license due to other issues yet).

I have built a version building the agent from source, see [this](https://git.zib.de/hpc-s-public/checkmk-agent.nix/-/blob/3eafe11bfa05b8aa206997fbfc9f10f59c0714c9/package-rust.nix) commit. I still need to test, once done I will update this PR.
Furthermore, I would need input whether we want multiple versions at once in nixpkgs. As of 26.06.2026 there are the following versions available for download on the official website: `2.5.0p7`, `2.4.0p32`, `2.3.0p48`, `2.2.0p47`, `2.1.0p49`, `2.0.0p39` where sometimes old versions get updates (in case of CVE's for example).
