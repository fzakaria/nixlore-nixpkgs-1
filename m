From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: pass --checkout when fetching submodules
Date: Fri, 04 Apr 2025 19:40:54 +0000
Message-ID: <286228.c2779598354@nixpkgs.nixlore.dev>
In-Reply-To: <286228@nixpkgs.nixlore.dev>
References: <286228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286228#issuecomment-2779598354
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur Any reason for this to be a draft still? Did this cause any issues in your testing?

While working on https://github.com/ngi-nix/ngipkgs/pull/681, I've noticed that despite doing `fetchSubmodules`, there were missing submodules in some fetched repos. When fetching [the coreboot repo](https://review.coreboot.org/coreboot), the log says:
```
Submodule 'intel-microcode' (https://review.coreboot.org/intel-microcode.git) registered for path '3rdparty/intel-microcode'
[...]
Skipping submodule '3rdparty/intel-microcode'
```

In local testing, I had to run `git submodule update --init --recursive --checkout` for them to get fetched, so exactly what is being proposed here.
