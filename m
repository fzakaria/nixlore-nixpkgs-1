From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir / erlang OTP : enable `wxWebView`
Date: Thu, 16 Nov 2023 13:09:47 +0000
Message-ID: <267712.c1814407956@nixpkgs.nixlore.dev>
In-Reply-To: <267712@nixpkgs.nixlore.dev>
References: <267712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267712#issuecomment-1814407956
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the fix is just changing the `withWebKit` flag on the `wxGTK` build(s) to `true` by default. Was wondering if there were any blockers there, so did some digging.

Seems that flag was originally introduced to fix a darwin build here: https://github.com/NixOS/nixpkgs/pull/163335/files
Then, later the darwin-only assertion around the flag was removed to fix the build: https://github.com/NixOS/nixpkgs/pull/165630/files

Since the package builds, seems like there aren't any technical hurdles around enabling it. Only other consideration is the additional dependencies around the elixir VM. Big question is whether you enable it both on `wxGTK31` *and* `wxGTK32`, or just `wxGTK32` for better backwards compat.
