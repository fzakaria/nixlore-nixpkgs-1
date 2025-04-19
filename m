From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpod-desktop: refactor; devpod{,-desktop}: 0.5.20 -> 0.6.15
Date: Sat, 19 Apr 2025 15:09:18 +0000
Message-ID: <341884.c2816745218@nixpkgs.nixlore.dev>
In-Reply-To: <341884@nixpkgs.nixlore.dev>
References: <341884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341884#issuecomment-2816745218
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, looks like the `deep-link` tauri plugin is trying to set the app as the default handler for the `devpod` scheme.

`.config/mimeapps.list`:
```
[Default Applications]
devpod=.DevPod Desktop-wrapped-handler.desktop
```

`.local/share/applications/".DevPod Desktop-wrapped-handler.desktop"`:
```
[Desktop Entry]
Type=Application
Name=devpod
Exec=/nix/store/yalks9lxqsy1rzlxhzcgyxbfm0y4rs09-devpod-desktop-0.6.15/bin/.DevPod Desktop-wrapped %u
Terminal=false
MimeType=x-scheme-handler/devpod;
NoDisplay=true
```

----

I think I'll patch this logic out, since it's mostly incorrect anyways.
(we shouldn't be using the `.*-wrapped` binary directly, we shouldn't have absolute paths in .desktop files)
