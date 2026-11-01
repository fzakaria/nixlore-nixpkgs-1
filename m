From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] qgroundcontrol: 4.4.5 -> 5.1.5
Date: Sun, 01 Nov 2026 22:25:28 +0000
Message-ID: <412266.c6564794238@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266#issuecomment-6564794238
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Pandapip1, thanks for all the work on this. I tested the current head (8b443f5) on x86_64-linux:

- `qgroundcontrol` builds, and flies an ArduCopter 4.6.3 SITL mission with it: connects over UDP, passes the terrain, shows the 8-waypoint AUTO mission, RTL and landing, no crash.
- The only failing check is nixpkgs-vet, on the new `ardupilot-parameters` (NPV-164, NPV-166). This fixes it here and the package builds the same:

```diff
--- a/pkgs/by-name/ar/ardupilot-parameters/package.nix
+++ b/pkgs/by-name/ar/ardupilot-parameters/package.nix
@@ -16,6 +16,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-PfOj0DGdKMq6X5a56AoiloBa/1ZppQJQKeiiIf7kKI0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   dontBuild = true;
   dontConfigure = true;
```

Would you mark it ready for review once that is in? While it is a draft it is unlikely to get a reviewer. And since it now adds 13 packages, splitting the standalone libraries (ulog-cpp, json11, picojson, tl-optional, xz-embedded…) into PRs of their own might make it easier to review and merge; I'm happy to help with that, or with anything else that gets it moving.
