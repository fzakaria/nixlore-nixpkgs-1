From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snapshot cannot play camera stream
Date: Mon, 27 Nov 2023 14:27:02 +0000
Message-ID: <261217.c1827940310@nixpkgs.nixlore.dev>
In-Reply-To: <261217@nixpkgs.nixlore.dev>
References: <261217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261217#issuecomment-1827940310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even weirder, on my work laptop, the camera works when started from terminal:

```
2023-11-27T14:15:38.413513Z  INFO snapshot::application::imp: Snapshot (org.gnome.Snapshot)    
2023-11-27T14:15:38.413524Z  INFO snapshot::application::imp: Version: 45.0    
2023-11-27T14:15:38.413525Z  INFO snapshot::application::imp: Datadir: /nix/store/3jn3nmf7kbrgnrfnlvrq494nhaqv1xzy-snapshot-45.0/share/snapshot    
2023-11-27T14:15:38.562766Z  INFO ashpd::desktop::request: Creating a org.freedesktop.portal.Request /org/freedesktop/portal/desktop/request/1_159/ashpd_WBoWzAvFBs
2023-11-27T14:15:38.564825Z  INFO ashpd::desktop::request: Received signal 'Response' on 'org.freedesktop.portal.Request'
2023-11-27T14:15:38.564863Z  INFO ashpd::proxy: Calling method org.freedesktop.portal.Camera:OpenPipeWireRemote
```

but not when started from Activities:

```
Nov 27 15:11:21 sy org.gnome.Snapshot.desktop[225701]: 2023-11-27T14:11:21.363954Z  INFO snapshot::application::imp: Snapshot (org.gnome.Snapshot)
Nov 27 15:11:21 sy org.gnome.Snapshot.desktop[225701]: 2023-11-27T14:11:21.363963Z  INFO snapshot::application::imp: Version: 45.0
Nov 27 15:11:21 sy org.gnome.Snapshot.desktop[225701]: 2023-11-27T14:11:21.363965Z  INFO snapshot::application::imp: Datadir: /nix/store/3jn3nmf7kbrgnrfnlvrq494nhaqv1xzy-snapshot-45.0/share/snapshot
Nov 27 15:11:21 sy systemd[203083]: Started Application launched by gnome-shell.
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit UNIT has finished successfully.
░░ 
░░ The job identifier is 1413.
Nov 27 15:11:21 sy org.gnome.Snapshot.desktop[225701]: 2023-11-27T14:11:21.511681Z  INFO ashpd::desktop::request: Creating a org.freedesktop.portal.Request /org/freedesktop/portal/desktop/request/1_133/ashpd_ERI3r1PRR7
```

![Camera with no detected cameras](https://github.com/NixOS/nixpkgs/assets/705123/02d47b71-d571-4927-b5f5-48d4fe2a2008)

Weirdly, there are no significant environment differences I can see:

[snapshot.console.env.txt](https://github.com/NixOS/nixpkgs/files/13476297/snapshot.console.env.txt)
[snapshot.gnome-shell.env.txt](https://github.com/NixOS/nixpkgs/files/13476298/snapshot.gnome-shell.env.txt)
