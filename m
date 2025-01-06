From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd does not manage hardware watchdog
Date: Mon, 06 Jan 2025 22:27:00 +0000
Message-ID: <370446.c2574035315@nixpkgs.nixlore.dev>
In-Reply-To: <370446@nixpkgs.nixlore.dev>
References: <370446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370446#issuecomment-2574035315
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, I think it makes sense for stage 1 watchdog to follow stage 2. It should remain configurable though, I think. Having an RFC0042-style settings attr makes sense. The thing we have to be careful about is that *some* things in `system.conf` do actually need to be different between stage 1 and stage 2, such as the `ManagerEnvironment` differing.
