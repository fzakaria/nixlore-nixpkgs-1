From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCodium broken on MacOS
Date: Tue, 14 Jan 2025 04:33:01 +0000
Message-ID: <320494.c2588926314@nixpkgs.nixlore.dev>
In-Reply-To: <320494@nixpkgs.nixlore.dev>
References: <320494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320494#issuecomment-2588926314
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the app through Apparency it looks like macOS is blocking launch because bundle resources are modified without updating the signature.

![CleanShot 2025-01-14 at 08 30 50@2x](https://github.com/user-attachments/assets/7a820595-957d-4094-bfc5-318d06a354e1)

Looks like Nix is patching scripts in the VSCodium.app bundle to replace `/bin/bash` to a version in the Nix store. I don't think it should do this on macOS, or at the very least it should resign the app with an ad-hoc signature after building?

![CleanShot 2025-01-14 at 08 31 34@2x](https://github.com/user-attachments/assets/4c292ec6-51a8-4b08-b482-e40155801eac)
