From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.X11XCB: fix broken dependencies
Date: Sun, 10 Mar 2024 15:10:32 +0000
Message-ID: <294728.c1987264168@nixpkgs.nixlore.dev>
In-Reply-To: <294728@nixpkgs.nixlore.dev>
References: <294728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294728#issuecomment-1987264168
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a sidenote: I've been thinking about a sort of pythonImportsCheck for perlPackages to find these kinds of problems. Maybe something like:

```
perlUseCheck = ["X11::XCB"];
```

That effectively runs something like:

```
perl -MX11::XCB -E 'say $X11::XCB::VERSION'
```
