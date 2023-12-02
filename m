From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.qtile-extras on `nixpkgs/nixos-23.11`
Date: Sat, 02 Dec 2023 12:03:51 +0000
Message-ID: <271610.c1837132141@nixpkgs.nixlore.dev>
In-Reply-To: <271610@nixpkgs.nixlore.dev>
References: <271610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271610#issuecomment-1837132141
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I could tell from git bisecting, this broke in commit `8dfad603247387df1df4826b8bea58efc5d012d8` (this was a merge from the staging branch)
I'll do some more research on what exactly broke it.

Turns out, this was the update which made python 3.11 the default, but this is not what caused the problem.

The update from `python3.pkgs.stravalib` version `1.2.0` to `1.5` caused the issue.
(`Activity.*` constants were deprecated in the `1.2.0->1.3.0` update)

This could be solved by replacing `Activity.RUN` with `"Run"`

However I was encountering other problems with the `Unit`s passed to `stravalib`, which passes it to `pydantic`

I hope I could help, but I can't figure out how to solve this
