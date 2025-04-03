From: "jimeh" <jimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Thu, 03 Apr 2025 10:32:55 +0000
Message-ID: <395169.c2775281057@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2775281057
X-GitHub-Login: jimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@panchoh yes, native comp is fully working without issue too:

  Screenshot
![Image](https://github.com/user-attachments/assets/7c37e097-b49f-4291-8e0e-b49ad869a1a0)

However, I did need to do some tidying up of `CFLAGS` and `LDFLAGS` that I set, as I used to just copy in values from `NIX_CFLAGS_COMPILE` and `NIX_LDFLAGS` without modification. But that was leading to libgccjit producing output binaries that had a duplicate rpaths.

I haven't done a proper diff of old vs new CFLAGS/LDFLAGS values yet to see exactly what the cause is, but I will next I have time to sit down and fix up my nightly builds properly.

If it helps, I have quickly signed and notarized the builds I got working last night for the sake of trying to see if it is fixed for other people too. I've uploaded them here: https://github.com/jimeh/emacs-builds/releases/tag/test-builds-issue-52

Do note, that my builds are self-contained in such a way that gcc, libgccjit and nearly all other shared libraries are bundled into the Emacs.app bundle to the point a fresh macOS install only needs Xcode or Xcode Command Line Tools installed for native comp to work.

So a working Nix installation is not relevant for running the app, but Nix was used as a source of build-time and run-time dependencies and shared libraries during the build process.
