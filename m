From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Fri, 13 Sep 2024 12:37:50 +0000
Message-ID: <331150.c2348856295@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2348856295
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For users updating there's a few things that need to be done:
- Reset all modded games to a vanilla state
  - e.g. wipe steam library and reinstall
  - or "purge" in the pre-upgrade version of nexusmods-app
  - or `NexusMods.App uninstall-app` (before updating)
- Wipe app config
  - e.g. `NexusMods.App uninstall-app`
  - or `rm -rf ~/.local/{share,state}/NexusMods.App`
- Remove any dynamically installed desktop entries
  - e.g. `rm ~/.local/share/applications/com.nexusmods.app.desktop`
  - `NexusMods.App uninstall-app` **does not** do this :slightly_frowning_face:

Details

I tested whether `uninstall-app` will remove dynamically installed desktop entries:
```
$ touch ~/.local/share/applications/com.nexusmods.app.desktop

$ NexusMods.App uninstall-app
Deleted file: /home/matt/.local/state/NexusMods.App/Logs/nexusmods.app.main.current.logDeleted file: /home/matt/.local/state/NexusMods.App/Logs/nexusmods.app.slim.current.logDeleted directory: /home/matt/.local/share/NexusMods.App/DataModel/MnemonicDB.rocksdbDeleted directory: /home/matt/.local/state/NexusMods.App/LogsDeleted directory: /home/matt/.local/share/NexusMods.App/ConfigsDeleted directory: /home/matt/.local/share/NexusMods.App/DataModelApplication uninstalled successfully⏎

$ ls ~/.local/share/applications/com.nexusmods.app.desktop
/home/matt/.local/share/applications/com.nexusmods.app.desktop

```
Its unfortunate that this all needs to be done, and it's made more awkward by the fact that most users won't know the app will get updated when they bump their system config, let alone that these steps are required.

> [!NOTE]
> The help text for `uninstall-app` is: _Uninstall the application and revert games to their original state_
> I believe it'd have to be run using the app version that generated the app config.

---

I think we need to accept that the app is still "unstable" and new versions have breaking changes. :sweat:

Does this mean we should be retaining old versions we've packaged to allow users to pin a version they use (`pkgs.nexusmods-app-0.4.1` & `pkgs.nexusmods-app-0.6.0`)? Or should we simply ask users to deal with all this themselves, until things stabilize upstream? Perhaps add some user-guides to the nixos wiki...
