From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fteqw: desktop file, tools, fteqtv, master server, & plugins missing
Date: Thu, 25 Jul 2024 11:09:57 +0000
Message-ID: <329805.c2250070833@nixpkgs.nixlore.dev>
In-Reply-To: <329805@nixpkgs.nixlore.dev>
References: <329805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329805#issuecomment-2250070833
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does seem like a bit much to install the entire `fteqw` derivation containing both client and server and fteqtv and such, if all you need is the iqmtool.

The one reason I can think of for keeping a separate `fteqw-dedicated` derivation is that headless systems may not want to install OpenGL/Vulkan libs. ~~Otherwise, the `fteqw` derivation already contains "both client and server". The engine binary it ships currently is perfectly capable of being a server; this is how most Quake & Quake derived engines work, really, & I'd keep it that way because I believe that's necessary to be able to have, among other things, singleplayer. Yeah.~~ (I misunderstood your comment, I think)

(a client only version _can_ be built if you use `-DFTE_ENGINE_CLIENT_ONLY=true`; this doesn't make the combined version not be built, it just adds the client only version to the build; feel free to add this to the non `-dedicated` output)

On `iqmtool` or the various other tools…I can't say I've ever heard anyone who just wants `iqmtool`. :)
So I'd say split it up if someone wants it to be split up in the future.

Also…do check the build log & `CMakeCache.txt` file to make sure all deps are satisfied. The full build of FTE's got a lot more stuff than what we ship currently, & links to a fair amount more libraries. That, & the message received when OpenXR is missing is quite funny.
