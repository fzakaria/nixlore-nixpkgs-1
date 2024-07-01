From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 01 Jul 2024 21:50:15 +0000
Message-ID: <292324.c2201136819@nixpkgs.nixlore.dev>
In-Reply-To: <292324@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#issuecomment-2201136819
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your comments. I've addressed all of them in my private branch, but discovered that the test is flaky. Turns out process substitution with `>( ... )` is asynchronous -- bash doesn't wait for those substituted processes and can terminate early, causing the application to fail.

I've been trying different approaches without process substitution, but didn't get there yet. Will re-request your review with v2.
