From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 16:46:14 +0000
Message-ID: <294516.c2000053269@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#issuecomment-2000053269
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I have created `patchAntBuildfilesHook`, which works by auto-detecting ant buildfiles and patching them with `xmlstarlet`. The requirements are that they should end in `.xml` and have a top-level `<project>` node with a `<target>` node inside. This should avoid detecting `maven`'s `pom.xml` files, which also have a top-level `<project>` node. If a buildfile is not detected for some reason, you can manually call the `patchAntBuildfile` shell function. If something goes wrong with the automatic patching, you can set `dontPatchAntBuildfiles = true` to disable the auto-detection.

@de11n, @bjornfor, could you give me some feedback about what you think about this hook?
