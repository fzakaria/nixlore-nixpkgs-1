From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix running NixOS tests on darwin
Date: Fri, 09 May 2025 16:44:07 +0000
Message-ID: <405599.c2867254132@nixpkgs.nixlore.dev>
In-Reply-To: <405599@nixpkgs.nixlore.dev>
References: <405599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405599#issuecomment-2867254132
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this will make (some of) those jobs reappear on Hydra.  Random test case:
```
$ nix eval -f pkgs/top-level/release.nix tests.testers.nixosTest-example.x86_64-darwin.outPath
"/nix/store/qnkk51l596x4sa9fip2m3mwrfrbinmhw-vm-test-run-nixosTest-test"
```

I'd expect the job not be generated, i.e. as before this PR:
```
error: attribute 'x86_64-darwin' in selection path 'tests.testers.nixosTest-example.x86_64-darwin.outPath' not found
```
