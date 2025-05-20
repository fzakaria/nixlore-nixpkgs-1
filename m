From: "Hartmnt" <Hartmnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 20 May 2025 15:54:14 +0000
Message-ID: <384691.c2895008254@nixpkgs.nixlore.dev>
In-Reply-To: <384691@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#issuecomment-2895008254
X-GitHub-Login: Hartmnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Not sure, if this is the right place at the right time to add this:

I have toyed around with NixOS a little bit myself and noticed that both mumble and mumble-server (aka murmur) are built without the ``-DBUILD_NUMBER`` cmake flag.
This is not a huge problem, but both the client UI as well as the network protocol messages report ``1.5.0`` for both packages. While this does not break anything, it would be nice to be able to know the patch level servers and clients are on.
Since you are refactoring the package structure and hard-coding the source version (``1.5.735``) anyway, would it be possible to use the "build" component of that version string as ``-D BUILD_NUMBER=735``? Is there a utility function to parse semver strings by any chance?
