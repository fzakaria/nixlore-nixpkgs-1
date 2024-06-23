From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidpython2: init at 2.1.0
Date: Sun, 23 Jun 2024 21:35:21 +0000
Message-ID: <305753.rc1650190034@nixpkgs.nixlore.dev>
In-Reply-To: <305753.rc1646755343@nixpkgs.nixlore.dev>
References: <305753@nixpkgs.nixlore.dev> <305753.rc1646755343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305753#discussion_r1650190034
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solidpython2/default.nix b/pkgs/development/python-modules/solidpython2/default.nix

I've been able to patch the tests so that we are able to run the text output comparison part of the tests.
However I wasn't able to get the `openscad` part of the tests running. I've tried running the tests with `xvfb-run`, but `openscad` fails to generate the images with `glXChooseFBConfig failed`. I was able to run the tests in my desktop, so it seems that this is an issue of configuring the xserver correctly with xvfb-run.
But once OpenScad releases a new version this shouldn't be a problem, as it seems that there has been work in making `openscad` work in a headless way https://github.com/openscad/openscad/issues/4613#issuecomment-2146592621.
So I think its ok to drop that part of the tests until they are runnable without the need of xserver.
