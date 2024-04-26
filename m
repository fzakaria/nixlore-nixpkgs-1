From: "cfergeau" <cfergeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: init at 0.5.0
Date: Fri, 26 Apr 2024 08:15:32 +0000
Message-ID: <306438.c2078876706@nixpkgs.nixlore.dev>
In-Reply-To: <306438@nixpkgs.nixlore.dev>
References: <306438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306438#issuecomment-2078876706
X-GitHub-Login: cfergeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package doesn't work in it's current state
> 
> ```
> podman machine start
> Starting machine "podman-machine-default"
> Error: vfkit exited unexpectedly with exit code 1
> ```

This can happen if `codesign --entitlements vf.entitlements -f -s - $out/bin/vfkit` did not run as expected. Can you check `codesign -dv --entitlements - $(which vfkit)` ?
