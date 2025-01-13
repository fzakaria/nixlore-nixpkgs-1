From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password cli stuck on read
Date: Mon, 13 Jan 2025 16:08:14 +0000
Message-ID: <373415.c2587543172@nixpkgs.nixlore.dev>
In-Reply-To: <373415@nixpkgs.nixlore.dev>
References: <373415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373415#issuecomment-2587543172
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting. I wonder what makes it work for you. I'm on wayland, sway, nixpkgs-unstable, . Apparently the package definition of NixOS also isn't the problem here. I've reused the latest definition and overridden the `src` to switch to different versions. Here are the results:

* 8.10.23: success
* 8.10.36: success
* 8.10.40: success
* 8.10.41: not found
* 8.10.42: not found
* 8.10.43: not found
* 8.10.44: fail
* 8.10.46: fail
* 8.10.48: fail
* 8.10.56: fail

So apparently something changed between 8.10.40 and 8.10.44.
