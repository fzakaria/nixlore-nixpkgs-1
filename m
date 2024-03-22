From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-pgrx: refactor
Date: Fri, 22 Mar 2024 02:21:52 +0000
Message-ID: <296336.c2014194094@nixpkgs.nixlore.dev>
In-Reply-To: <296336@nixpkgs.nixlore.dev>
References: <296336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296336#issuecomment-2014194094
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the delay.  Yeah, I noticed that. Thank you for pushing it upstream.
But while pgrx get stabilized, I think it will better to expose these versions to avoid duplicated code in the extensions.

>Are you waiting for something more to mark it as ready for review ?

I was planing to work on `buildPgrxExtension` to offer a better interface. I was thinking of something like:
```nix
{ buildPgrxExtension }:

buildPgrxExtension {
  pgrx = "0.11.2";

  pname = "pgvecto-rs";
  version = "0.2.1";
  /* ... */
}
```
But, I'll leave it to another PR.
