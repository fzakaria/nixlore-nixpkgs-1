From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: remove unused dependencies
Date: Wed, 09 Apr 2025 08:40:21 +0000
Message-ID: <397276.c2788809887@nixpkgs.nixlore.dev>
In-Reply-To: <397276@nixpkgs.nixlore.dev>
References: <397276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397276#issuecomment-2788809887
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong Thanks for checking!
It does not change the functionality of the final program (at least on Linux platforms that I could test).

For the re2 package, I have checked the source on npm. It does not include the build directory, and it fetches a prebuilt `re2.node` file into `re2/build/Release`, so the result would be the same. The `re2/vendor` directory is used for building the `re2.node` binary, so it is not needed at runtime.

The node-gyp package is only used for building re2, so it is not needed at runtime. I could not remove the whole directory because of some dangling links to the `node-gyp`  directory were not required. It is possible to remove the directory and all the files that link to it, but I figured it was not worth tracking down the files.

I don't know what the issue is on the Darwin build, so I will change this to a draft until I figure it out.
