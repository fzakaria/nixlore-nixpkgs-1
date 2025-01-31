From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocblas: fails to install
Date: Fri, 31 Jan 2025 19:59:36 +0000
Message-ID: <378311.c2628284819@nixpkgs.nixlore.dev>
In-Reply-To: <378311@nixpkgs.nixlore.dev>
References: <378311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378311#issuecomment-2628284819
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it was just about mixing packages from different channels, you could have more than one nixpkgs flake input, pointing at different branches, and mix them that way. However, i think that only applies to modules, if the module supports some config option to pass in a package, and I am pretty sure ROCm does not support such an option.

There is no separate channel or anything like that for ROCm. That should not be necessary.

I think we could have caught this before it hit unstable, if we were notified about the broken builds when the change that caused this got merged into the staging branch, and broke the build of those ROCm packages there. That way I think we could have fixed this without the issue ever showing up in unstable. I am not sure if we have the capability to send out such notifications to maintainers right now. I think this used to be a thing at some point.
