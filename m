From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 10:39:21 +0000
Message-ID: <396271.r2744859765@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#pullrequestreview-2744859765
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dtomvan, thanks again for the suggestion to use desktop-file-utils. I've updated the installPhase to use desktop-file-edit like this:
```nix
local desktopFile="$out/share/applications/freedownloadmanager.desktop"
desktop-file-edit --set-key=Exec --set-value=fdm "$desktopFile"
desktop-file-edit --set-key=Icon --set-value=freedownloadmanager "$desktopFile"
```
Does this look like the correct way to apply the changes? Let me know if any adjustments are needed. Thanks!
