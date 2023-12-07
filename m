From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 9.9.2 -> 9.10.0
Date: Thu, 07 Dec 2023 06:33:16 +0000
Message-ID: <272139.c1844738260@nixpkgs.nixlore.dev>
In-Reply-To: <272139@nixpkgs.nixlore.dev>
References: <272139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272139#issuecomment-1844738260
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok that did the trick, thank you very much. How is it that the same commands didn’t work in the `installPhase`? I didn’t find anything relevant in nixpkgs documentation.

While this is working, I’m not sure it’s a good idea to patch the git binary to use the one from nixpkgs, since in the UI the version stated is wrong:

![Screenshot from 2023-12-07 07-28-44](https://github.com/NixOS/nixpkgs/assets/8753998/bfea163c-c856-4750-85dd-5e1066af1bd3)

```
/nix/store/z2h6ndg9sh9v0ni0j0821w6q8wb8hmff-gitkraken-9.10.0/share/gitkraken/resources/app.asar.unpacked/git/bin/git --version  
git version 2.42.0
```

One way that I think we could do that is to force the bundled `git` binary version to be the same as the one stated in the UI. I think it might be something hardcoded in code by Gitkraken developers. What do you think?

**UPDATE:** seems git 2.39.3 never hit the nixpkgs repository ([see e279eef](https://github.com/NixOS/nixpkgs/commit/e279eef0b3d99158a476c2c9e0b70896934a7b54)). Not sure what to do then. Doing this change, with the drift from what’s stated in the UI and what’s really being used, doesn’t make me comfortable. But I may be overthinking things in the end…
