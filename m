From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Blender Extensions
Date: Sun, 08 Dec 2024 17:10:33 +0000
Message-ID: <363152.c2526264724@nixpkgs.nixlore.dev>
In-Reply-To: <363152@nixpkgs.nixlore.dev>
References: <363152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363152#issuecomment-2526264724
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, just letting you know :)

Okay, looking at [that addon](https://github.com/carson-katri/dream-textures) it has a bunch of additional Python dependencies. I’m not sure the best way to go about that, most addons I’ve encountered don’t have additional deps via PyPi. You should be able to install those dependencies somewhere and then e.g. `PYTHONPATH=/path/to/extra/pythondeps blender`. I haven’t tried it though. In theory they could, alternatively, all be vendored in the addon dir maybe… Either way, be sure to use the same Python as Blender (from `pkgs.blender.passthru.python`). There is *also* `pkgs.blender.withPackages (pyPkgs: [ pyPkgs.mypythondep ])`, which is probably the “right” way to do this, but I personally haven’t actually used it.

This is all assuming that the biggest obstacle to using that dream-textures addon is the Python deps. After adding the Python deps then the regular addon src should be installable as usual or as in my previous comment.
