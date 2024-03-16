From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sweethome3d.application
Date: Sat, 16 Mar 2024 10:47:16 +0000
Message-ID: <296381.c2001946238@nixpkgs.nixlore.dev>
In-Reply-To: <296381@nixpkgs.nixlore.dev>
References: <296381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296381#issuecomment-2001946238
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Java also fails to build `sweethome3d.textures-editor` and `sweethome3d.furniture-editor`

It seems like `jdk21`, the latest Java version does not support generating Java 7 compatible jars. This can be fixed by either locking the jdk version to something earlier, like `jdk17` (which is the previous LTS version) or by patching the ant buildfile to not target the older source versions.
