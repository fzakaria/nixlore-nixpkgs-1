From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 30 Jul 2024 23:53:10 +0000
Message-ID: <310474.c2259383998@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2259383998
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador  systemd --user may not work because  it doesn't start when login. Let's use root now. Anyway, according to my test, we should make sure that it has following permissions:

1. Read and write /tmp(just enable PrivateTmp)
2. Read and write /var/lib/todesk(the desktop application should write and read this. The account info was stored here.😅 We create a group or just make it 0777)
3. Read the user's Xauthority.(That means it is hard to use non-root)
4. Read all the process(at least desktop todesk app)
4. Communicate with X server.
5. Network
6. Allow reading or writing files that user choose(for the file transfering)
6. Reboot and shutdown(todesk can do these thing remotely)
7. Hardware video encode(I'm not sure if these work are done in service or desktop app)(optional)


According to what developer said, they only support iHD. Also I don't have any device to test if amd and nvidia works, so we just leave iHD here.

![Screenshot_20240731-122711_ToDesk.png](https://github.com/user-attachments/assets/73688e7c-2988-441d-844b-360a14e3ce4e)

![Screenshot_20240731-122708_ToDesk.png](https://github.com/user-attachments/assets/97fa8d53-9a01-4c0a-968a-4cc2272b054d)
