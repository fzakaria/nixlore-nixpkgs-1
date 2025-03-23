From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "expat: 2.6.4 -> 2.7.0"
Date: Sun, 23 Mar 2025 08:13:15 +0000
Message-ID: <392267.c2746083880@nixpkgs.nixlore.dev>
In-Reply-To: <392267@nixpkgs.nixlore.dev>
References: <392267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392267#issuecomment-2746083880
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am somewhat surprised this even breaks to expat, looking at expat changelog:
https://github.com/libexpat/libexpat/compare/R_2_6_4...R_2_7_0?short_path=115d571#diff-115d571f9761592c10d3f0ce13c1bc434602251946353daed410fba8c3b9daa7
The vast majority of changes are:
- github workflows (`.github/*`)
- documentation/changelogs/comments (2024->2025, http->https, actual changelogs)
- improvements to tests, fuzzes and overall coverage
- changes to the win32 part of the lib (shouldn't affect us, i think?)

The only *relevant* change in expat i can see is changes to the Cmake files. Apparently expat now depends on protobuf? However protobuf is also not listed in the inputs in expat. I am a little confused *why* this breaks at all, but will poke in a bit. Though i won't stop you from unblocking the channel.
