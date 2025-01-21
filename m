From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2: incorrect profile subdir
Date: Tue, 21 Jan 2025 19:39:14 +0000
Message-ID: <369732.c2605586319@nixpkgs.nixlore.dev>
In-Reply-To: <369732@nixpkgs.nixlore.dev>
References: <369732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369732#issuecomment-2605586319
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that's because the arguments are called not like I thought.

Indeed, this breaks on master:
```
buildFHSEnv {
  name="test"; 
  targetPkgs=p: with p; [lvm2];
}
```
