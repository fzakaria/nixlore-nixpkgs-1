From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/cli: add wrappingValueString option to `toGNUCommandLineShell`
Date: Mon, 13 Jan 2025 18:00:39 +0000
Message-ID: <373332.c2587807638@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332#issuecomment-2587807638
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't sound right, the point of `toGNUCommandLineShell` is to return a list of arguments, which you can then use with e.g. `escapeShellArgs` (or some different escaping mechanism) to turn it into a string suitable to pass to e.g. bash. Is there a reason this doesn't work for you? #373291 doesn't mention anything about that.

Well, it's `toGNUCommandLine` that returns a list. `toGNUCommandLineShell` is a wrapper adding `escapeShellArgs`.

And I think you may be confused because I made changes since the original post, as mentioned in the comments(should've made an edit clarifying, that's my bad). The plan was never to make it not return a list - it was to make it put an option and its value in the same list element. So, this input:
```nix
{
  foo = "bar";
  hello = "hi";
}
when passed into `GNUcommandLineShell`, resulted in:
```nix
[
  "--foo"
  "bar"
  "--hello"
  "hi"
]
```
My change would've created an output like this:
```nix
[
  "--foo bar"
  "--hello hi"
]
```
But I realized that would create unforeseen changes and break a lot of workflows, including `toGNUCommandLineShell` with `escapeShellArgs`. So I removed that change from the commits. Now, the PR only adds the new flag, plus a lib test.
