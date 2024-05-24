From: "jayrahdevore" <jayrahdevore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: depthai-core
Date: Fri, 24 May 2024 15:21:01 +0000
Message-ID: <292618.c2129803606@nixpkgs.nixlore.dev>
In-Reply-To: <292618@nixpkgs.nixlore.dev>
References: <292618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292618#issuecomment-2129803606
X-GitHub-Login: jayrahdevore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a few months ago and got it to build.  However, in the end, I ended up just using the binary python release.  That said, I wanted to post a few things I found in case anyone wants to pick it up:

- The depthai tooling uses hunter by default to download dependencies during configure and fails in the sandbox.  For the same reason, there are also [issues packaging it for yocto](https://github.com/luxonis/depthai-core/issues/447).  There is a cmake flag to disable it but I still had to make a few changes (similar to those in the linked issue) to get it to build without hunter
- Several of the depthai dependencies include patches not included in upstream
- I had to pull `spdlog` from nixpkgs 21 (and override `fmt` to be of version `7.0.3`)

Anyways, this information is bound to change as it sits.  That said, I hope it's helpful to someone who is able to take it on
