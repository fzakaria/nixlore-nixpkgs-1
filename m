From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 14:10:43 +0000
Message-ID: <318647.c2182832559@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2182832559
X-GitHub-Login: erri120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good to know. Based on Nexus-Mods/NexusMods.App#1669, Nexus-Mods/NexusMods.App#1668 and similar issues, upstream seem keen to streamline the packaging process. I wonder if they'd be willing to move desktop files into the "main" build process?

What would be the easiest for you? I was thinking about having a `nexusmods-app.desktop` and `nexusmods-app-nxm.desktop` file inside the repo itself, containing everything except the `Path` value. Example:

```
[Desktop Entry]
Name=NexusMods.App NXM Handler
Terminal=false
Type=Application
Exec=NexusMods.App protocol-invoke --url %u
NoDisplay=true
MimeType=x-scheme-handler/nxm
```

`Exec` and either be a full path or just the file name. We can't use a static full path, and if you just have a file name, then the executable has to be inside `$PATH`, as detailed by the [specs](https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html#exec-variables).
