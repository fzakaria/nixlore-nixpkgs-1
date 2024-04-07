From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: make `/tmp`
Date: Sun, 07 Apr 2024 18:37:39 +0000
Message-ID: <301755.c2041557435@nixpkgs.nixlore.dev>
In-Reply-To: <301755@nixpkgs.nixlore.dev>
References: <301755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301755#issuecomment-2041557435
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containers are not required to comply with anything except their runtime's requirements and the requirements of the application.

> * a) Should `pkgs.dockerTools` continue to ship POSIX-incompatible Docker images lacking the `/tmp` directory?

Yes, but _you_ are responsible for the shipping part. `streamLayeredImage` is just a tool, which is at the bottom of the "stack", so it should be flexible rather than opinionated.


> * b) If it is undesirable that all the image have the `/tmp` directory in the perspective of security, should

Thank you for bringing this up. I would prefer for it to be removed. I'll cross-post.
