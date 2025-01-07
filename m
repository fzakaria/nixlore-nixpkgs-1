From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test
Date: Tue, 07 Jan 2025 21:13:17 +0000
Message-ID: <371915.c2576230507@nixpkgs.nixlore.dev>
In-Reply-To: <371915@nixpkgs.nixlore.dev>
References: <371915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371915#issuecomment-2576230507
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look like it fails in library code: https://github.com/google/glog/blob/v0.7.1/src/logging.cc#L2236-L2340
Since the log stops after `[ RUN      ] EmailLogging.ValidAddress`, which just goes straight to that function.

I am a bit confused no one else noticed the failure so far, since PIE is the default elsewhere..
