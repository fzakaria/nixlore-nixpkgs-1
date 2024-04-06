From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glsl_analyzer: init at 1.4.5
Date: Sat, 06 Apr 2024 14:59:43 +0000
Message-ID: <295076.c2041111730@nixpkgs.nixlore.dev>
In-Reply-To: <295076@nixpkgs.nixlore.dev>
References: <295076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295076#issuecomment-2041111730
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that the Darwin build failed with error: unable to create compilation: DarwinSdkNotFound. This seems like an issue with upstream Zig. The only reference that I could find to this is https://github.com/ziglang/zig/issues/10217#issuecomment-1858840393. I'm just going to add Darwin as a badPlatform.

Zig in nixpkgs fails to build on aarch64-darwin with exactly that error when the sandbox is enabled. I found this locally in an unrelated setting and disabling the sandbox fixed it.
