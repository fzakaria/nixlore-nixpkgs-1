From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Tries to stop transient mount units
Date: Sun, 10 Nov 2024 07:00:06 +0000
Message-ID: <343975.c2466614696@nixpkgs.nixlore.dev>
In-Reply-To: <343975@nixpkgs.nixlore.dev>
References: <343975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343975#issuecomment-2466614696
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Yes, because the test was switching from a configuration that had a `/nix/store` mount in `fstab` to one that didn't. The fix was to switch instead to a configuration that doesn't remove that mount from `fstab`. With stc-perl, we had exactly the same problem; it tried to stop `nix-store.mount`. But it wasn't reported as an error because the script was insufficient to realize there was an error.
