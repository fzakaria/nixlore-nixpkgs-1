From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Tue, 29 Jul 2025 21:50:18 +0000
Message-ID: <330017.c3134175729@nixpkgs.nixlore.dev>
In-Reply-To: <330017@nixpkgs.nixlore.dev>
References: <330017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330017#issuecomment-3134175729
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still believe the way forward is for NixOS to track the files it manages in a well-known state file rather than trying to derive information from file names. The whole issue last time was simply that the regex we use to identify which entries we're allowed to delete didn't work correctly. If we just track which files we put there in the first place, we don't need to use a regex for that; we can look at the pre-existing state file, identify any listed entries that won't be needed in the new state, and delete those.
