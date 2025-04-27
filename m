From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ferdium: Autostarts even though not part of active system generation
Date: Sun, 27 Apr 2025 17:08:55 +0000
Message-ID: <402309.c2833552256@nixpkgs.nixlore.dev>
In-Reply-To: <402309@nixpkgs.nixlore.dev>
References: <402309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402309#issuecomment-2833552256
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe, the problem could be solved partly by referring to the "current-system" instead of the package in the store directly, in the autostart desktop shortcut.

Something like this:

```patch
diff --git a/.ferdium-wrapped.desktop b/.ferdium-wrapped.desktop
index ca42bd2..9f3c503 100644
--- a/.ferdium-wrapped.desktop
+++ b/.ferdium-wrapped.desktop
@@ -3,6 +3,6 @@ Type=Application
 Version=1.0
 Name=.ferdium-wrapped
 Comment=.ferdium-wrappedstartup script
-Exec=/nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0/opt/Ferdium/.ferdium-wrapped
+Exec=/run/current-system/sw/bin/ferdium-wrapper
 StartupNotify=false
 Terminal=false
```

Then the autostart entry would point to a non-existing script or binary when a generation doesn't have Ferdium installed. Not perfect (the autostart entry will still pollute the local user configuration), but better than nothing.
