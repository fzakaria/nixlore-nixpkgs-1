From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Sat, 29 Jun 2024 19:42:41 +0000
Message-ID: <316536.c2198319454@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2198319454
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, I am beginning to think that maybe there is an issue with the undetected-chromedriver library. I have updated [this gist](https://gist.github.com/liam-murphy14/38b5cac8bfb3247fdcc0e270e68186af) with more testing details, but will summarize here.

Basically, the library searches for a specific point in the `chromedriver` binary, injecting the patched code there. For the `chromedriver` version in `nixpkgs`, currently this check is failing. That is, the library is not able to find where to inject the custom code, so it is doing nothing. That is why the binary is not getting patched. I will confirm on Darwin that this is the difference. 

Testing evidence from gist:

update: trying to debug the build failures on linux, it appears to be an actual issue with the library itself. In order to test this, first run `nix shell nixpkgs#chromedriver` to get the normal, most up to date chromedriver in nixpkgs. Then, use the file `driver_test.py` below, and run `python3 driver_test.py $(which chromedriver)` from in the nix shell. In my own tests, I get

```
➜  python3 driver_test.py $(which chromedriver)
match_injected: None
if check fail
```

This test is what the `patcher.py` of undetected-chromedriver uses to determine where to patch the binary. If this `match_injected` is None, then it does nothing. This is why it is failing on Linux. I will try this out on Darwin to confirm, but i think it is the linux binary itself.

If this is the case, I am not sure what else to do, unfortunately. I will update my nixpkgs to latest on Linux and Darwin, and check again, but if this check is failing on linux nixpkgs chromedriver, then I don't think there is anything we can do.
