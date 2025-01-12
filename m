From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Sun, 12 Jan 2025 18:36:21 +0000
Message-ID: <337345.c2585863423@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2585863423
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will, but I wouldn't revert both changes now: it will make an even bigger mess.

I don’t think we should establish the precedent that breaking changes without consensus on stable branches get to stand because reverting them would also be breaking. (Personally, I didn’t leave further comments because I felt I’d said all I had to say and I don’t think any of the subsequent changes to the PR changed the substance of what I said.)

> I believe [438fd16](https://github.com/NixOS/nixpkgs/commit/438fd16359cf30090c66d3748727829afa90e814) also should be reverted. I don't understand why `pipewire` is the default instead of `alsa`.

That commit was part of moving from a default of PulseAudio on all our major desktop environments to PipeWire, which clearly shouldn’t be reverted. The `graphical-desktop.nix` module was created specifically to centralize common decisions across desktop environments like that. It was done in https://github.com/NixOS/nixpkgs/pull/339209, which originally just implemented the change for Plasma, but after further discussion it was moved into the central location as part of a mass migration away from PulseAudio. We’re definitely not defaulting to raw ALSA for standard desktop environment use.
