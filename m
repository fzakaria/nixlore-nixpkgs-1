From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add missing fonttools dependency
Date: Fri, 13 Dec 2024 12:30:00 +0000
Message-ID: <337512.c2541344828@nixpkgs.nixlore.dev>
In-Reply-To: <337512@nixpkgs.nixlore.dev>
References: <337512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337512#issuecomment-2541344828
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant You can see the errors when you start Calibre through `calibre-debug -g`, which will show a large number of errors like this (depending on your system fonts):
```
Failed to read metadata from font file: /usr/share/fonts/gsfonts/NimbusMonoPS-Bold.otf No module named 'fon
tTools'
Failed to read metadata from font file: /usr/share/fonts/gsfonts/NimbusSans-Bold.otf No module named 'fontT
ools'
Failed to read metadata from font file: /usr/share/fonts/gsfonts/StandardSymbolsPS.otf No module named 'fon
tTools'
...
```

Additionally, it also breaks Cover Generation, which you can find in 'Edit metadata individually':
![image](https://github.com/user-attachments/assets/5c3bccb1-a9d3-42db-8e66-32611495776b)
That list should show system fonts and allow you to install new fonts, similar to the scenario in 'Edit book'.
