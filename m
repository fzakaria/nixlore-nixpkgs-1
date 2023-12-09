From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Sat, 09 Dec 2023 06:27:45 +0000
Message-ID: <273068.c1848262890@nixpkgs.nixlore.dev>
In-Reply-To: <273068@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#issuecomment-1848262890
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, the tmpfs on `/tmp` was being overridden by later binds. Fixed that, but now I have the issue that `/tmp/dumps` doesn't carry through to the host anymore if it wasn't already present on the host.

I guess what I really need is a way for the steam package to tell `buildFHSEnv` that it wants to run a command on the host before `bwrap`, so I can create it.
