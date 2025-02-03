From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `tizen-studio`
Date: Mon, 03 Feb 2025 18:20:50 +0000
Message-ID: <346201.c2631739422@nixpkgs.nixlore.dev>
In-Reply-To: <346201@nixpkgs.nixlore.dev>
References: <346201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346201#issuecomment-2631739422
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvm its so cursed

1. data directory is hardcoded inside the install dir
- this can be worked around by setting it to `./tizen-studio-data` (relative path) and wrapping all executables with a script that cd's into the home dir

2. some components dont like having a r/o appliction dir
- notably, the Certificate Manager tool won't open unless it has a write access to a lockfile in it's directory 
(and even if that lockfile writable, it shows this weird error before opening:)
![Image](https://github.com/user-attachments/assets/ab3af466-2c0f-462c-9c2c-7b1a2c5ed3e0)

i'm yet to find a workaround for the second issue, i assume it would require a patch to some java code?

The IDE itself and tools like Device Manager seem to work fine with a r/o dir tho...
