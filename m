From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 19 Apr 2024 13:05:51 +0000
Message-ID: <290684.c2066538712@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2066538712
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something I don't understand is: where is e.g. /usr/lib/libicucore.A.dylib coming from? The file doesn't seem to exist, or isn't visible to my user, and shouldn't be mapped into the sandbox. I assume there's some sort of abstraction layer. I've tried playing around with DYLD_SHARED_*, but without much luck.

Ever since macOS 11.0, Darwin no longer provides the raw dylibs on disk. They’re stored together in the “dyld shared cache”, which is from where dyld loads system libraries.

The dylibs can be extracted using tools like: https://github.com/keith/dyld-shared-cache-extractor.
