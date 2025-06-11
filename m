From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] influxdb: 1.10.7 -> 1.12.0, influxdb2: 2.7.6 -> 2.7.12
Date: Wed, 11 Jun 2025 04:51:04 +0000
Message-ID: <410939.rc2139184592@nixpkgs.nixlore.dev>
In-Reply-To: <410939.r2915627866@nixpkgs.nixlore.dev>
References: <410939@nixpkgs.nixlore.dev> <410939.r2915627866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410939#discussion_r2139184592
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/fix-unsigned-char.patch b/pkgs/servers/nosql/influxdb2/fix-unsigned-char.patch

I apologize, I should have made it clearer what this solved when I added this patch originally! The issue this solves is still present on `aarch64-linux`, since the `c_char` type is unsigned there. The ofborg check got stuck at some point, but looking at the logs [here](https://logs.ofborg.org/?attempt_id=8c8b7bc4-6ec2-4a87-b0d5-d23101843bba&key=nixos%2Fnixpkgs.410939) shows the issue.

Could you readd this patch and include a link to my new PR https://github.com/influxdata/flux/pull/5542 so we know when we can definitely get rid of it? (Not sure if it's good practice to replace the checked-in patch with the PR/commit patch link, whatever you think is fine)

I never bothered to make a pull request after reporting the issue initially, and then the issue was closed as stale. Amusingly, someone at Azure also ran into this a few months ago, and just linked my patch instead of upstreaming, so I figure now that this has come up I ought to finish it off for good!
