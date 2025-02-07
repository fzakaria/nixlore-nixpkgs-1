From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cinnamon-desktop: printer applet in taskbar not functioning
Date: Fri, 07 Feb 2025 16:18:17 +0000
Message-ID: <380117.c2643381542@nixpkgs.nixlore.dev>
In-Reply-To: <380117@nixpkgs.nixlore.dev>
References: <380117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380117#issuecomment-2643381542
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I don't have a printer next to me :joy:

Here are some pointers I can think of:

1. There is this setting: https://github.com/user-attachments/assets/7148c839-b60c-4516-bba1-fbeabce0505b (when setting it to Always I can see the "Printers" menu even when I don't have a printer).

2. `cat /run/current-system/sw/share/cinnamon/applets/printers@cinnamon.org/applet.js | grep "if(this.show_icon == 'always'" -C 10` this line controls whether there is an icon.

3. And to check `printersCount` and `jobsCount` I think it relies on the output of `lpstat`, so you can probably check all the commands referenced in `cat /run/current-system/sw/share/cinnamon/applets/printers@cinnamon.org/applet.js | grep "lpstat"`

4. I think we replaced all `/usr/bin` to `/run/current-system/sw/bin` in packaging.
