From: "invertedEcho" <invertedEcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beammp-launcher: init at 2.4.0
Date: Sun, 29 Jun 2025 20:44:12 +0000
Message-ID: <413940.c3017089516@nixpkgs.nixlore.dev>
In-Reply-To: <413940@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940#issuecomment-3017089516
X-GitHub-Login: invertedEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [29/6/2025 15:32:14] [INFO] BeamMP Launcher v2.4.0
> [29/6/2025 15:32:15] [ERROR] GET to https://backend.beammp.com/sha/launcher?branch=&pk= failed: SSL peer certificate or SSH remote key was not OK
> [29/6/2025 15:32:15] [ERROR] Curl error: SSL certificate problem: certificate rejected
> [29/6/2025 15:32:15] [ERROR] GET to https://backend.beammp.com/version/launcher?branch=&pk= failed: SSL peer certificate or SSH remote key was not OK
> [29/6/2025 15:32:15] [ERROR] Curl error: SSL certificate problem: certificate rejected
> [29/6/2025 15:32:15] [INFO] Launcher version is up to date. Latest version:
> [29/6/2025 15:32:15] [INFO] IMPORTANT: You MUST keep this window open to play BeamMP!
> [29/6/2025 15:32:15] [ERROR] The game directory was not found.
> [29/6/2025 15:32:15] [ERROR] Exception in main(): filesystem error: cannot get file size: No such file or directory [/integrity.json]
> [29/6/2025 15:32:15] [INFO] Closing in 5 seconds
> [29/6/2025 15:32:15] [INFO] If this keeps happening, contact us on either: Forum: https://forum.beammp.com, Discord: https://discord.gg/beammp
> ```

Yeah, the SSL errors are to expected, see https://github.com/BeamMP/BeamMP-Launcher/issues/186
I haven't exactly looked what the issue is upstream, but perhaps not even an update will be required if they just fix their certificates/ or i guess cloudflare themself, i guess, probably unlikely that cloudflare itself is the issue.
Either way, I guess one could just create another PR updating the tag specified when upstream fixed this issue.
Unless upstream fixes the issue faster than this PR gets merged :sweat_smile:
