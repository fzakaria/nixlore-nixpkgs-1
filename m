From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet: october 2024 releases
Date: Sat, 12 Oct 2024 11:55:30 +0000
Message-ID: <348077.c2408536947@nixpkgs.nixlore.dev>
In-Reply-To: <348077@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077#issuecomment-2408536947
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar This includes a fix for a deadlock in update.py.  I could move it to a separate PR if you prefer.

It could be reproduced by rolling back dotnet 9 to rc.1 and running `nix-shell maintainers/scripts/update.nix --argstr package dotnetCorePackages.dotnet_8.vmr`.  I assume it's just because the upgrade process writes enough to stderr to cause it.

I tested:

- updating dotnet 8/9
- updating `mailpit` in order to cover `'commit' in package['supportedFeatures']`.
- forcing a failure to make sure stderr gets printed and goes in the log file
- removing `newVersion` and `files` from the output to test those fallback code paths
