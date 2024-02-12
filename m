From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/stub-ld: init module"
Date: Mon, 12 Feb 2024 21:05:51 +0000
Message-ID: <287246.c1939581462@nixpkgs.nixlore.dev>
In-Reply-To: <287246@nixpkgs.nixlore.dev>
References: <287246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287246#issuecomment-1939581462
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error is hard to debug; I don't expect most users to be able to bisect their nixpkgs to find where the problem was introduced.

This is rather difficult to fix. Adding an option to more easily disable the relevant functionality is easy enough, but it doesn't actually solve this part. I'm open to suggestions about how to do so. I currently still don't actually know much about the circumstances that cause issues here except that (probably) using nixos with a musl-based stdenv (on x86_64) causes an issue, though that doesn't give the same error message you quoted.

"I got an error message, so let's nuke the commit it bisects to" isn't exactly a constructive approach. Can we focus on what's actually going wrong, what circumstances it can happen in, and how best to fix it for everyone?

> The issue has been standing for two months.

I'd like to point out here that no actual issue was ever filed (and still hasn't been), no reproducer, information about the circumstances of the error, or useful part of the trace was given, and you never followed up on the request for more information, or showed any further interest in solving the problem. Nor did anyone else report a similar issue afaik. It's not unreasonable that nothing happened until someone else came along with more useful information a week ago. And I still don't have enough information to feel certain if your issue is actually the same as theirs.

It's clear the misbehavior is confined to an *extremely* narrow portion of the userbase. Yoyo-ing functionality for everyone for that still seems unwarranted to me. Let's just get it diagnosed and fixed as quick as we can.

The basic question is: What should we change `pkgs.stdenv.isx86_64` to in order to properly count out the cases where the i686 package set doesn't evaluate correctly? (Assuming that your problem is also a variant of that issue)
