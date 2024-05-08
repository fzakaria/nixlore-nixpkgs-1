From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Wed, 08 May 2024 11:14:18 +0000
Message-ID: <309937.c2100339128@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2100339128
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your older commits had a patch file, but it was just a duplicate of the `default.nix` file with the `.patch` extension (As seen in d49b7d30f35aeabdb6bc0617a09a7bf29d50ecbe). There was no actual patch in that commit, so I don't know what your original approach was. After looking at the project, I found that only `cmake/BuildQCoro.cmake` was trying to download something from GitHub and I just got rid of that logic and patch the path for `qcoro`

I noticed you were downloading `qcoro` with `fetchFromGitHub` to patch the source code. This isn't needed as `qcoro` is already packaged in nixpkgs

I was able to build the package on `x86_64-linux` and run the GUI program, but I don't know how to use it. So I don't know if everything is working correctly. Please let me know if there are any issues.
