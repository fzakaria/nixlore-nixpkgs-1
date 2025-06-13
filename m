From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Bug] GTK applications are Broken on Wayland on Intel (but only for me?)
Date: Fri, 13 Jun 2025 03:50:25 +0000
Message-ID: <416322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416322
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so I am going to start with the basics:

Intel i7 4720 HQ
Intel HD 4600
nVidia GTX 950M

I updated my system the other day and on startup, GTK is  kind of broken, but only on Wayland. X11 all is fine.

![Image](https://github.com/user-attachments/assets/ce118f95-6c80-4857-9460-8a127143709e)

From left to right there, is the Firefox file open dialog, Gnome Welcome, and a File Window.

I was unable to figure out why it was doing this. I went and grabbed my USB with the 25.05 ISO on it, and it worked fine. I went through a series of builds, testing to see where the bug was introduced, as the *latest* ISO *does* present the bug as well, isolating it from my existing system entirely. The bug did not seem to care about nVidia Driver, or Kernel (LTS vs 6.15).

❌  means it has the bug
✅  means no bug

`55d1f923c480dadce40f5231feb472e81b0bab48` `2025-05-23 1:14:30 p.m` ✅ 
`7282cb574e0607e65224d33be8241eae7cfe0979` `2025-05-30 2:27:26 a.m.` ✅ 
`a59eb7800787c926045d51b70982ae285faa2346` `2025-06-02 1:36:14 a.m.` ❌ (Appears to be backporting a Discord Update, so likely unrelated)
`10d7f8d34e5eb9c0f9a0485186c1ca691d2c5922` `2025-06-02 8:54:22 p.m` ❌ 

So the bug was introduced between
2025-05-30 2:27:26 a.m. and 2025-06-02 1:36:14 a.m. 
(Or rather, between the two above where the status changes.)

Builds were pulled from https://releases.nixos.org/?prefix=nixos/25.05/ for the purposes of this testing.

I'm honestly not sure *who* is the appropriate person(s) to ping.

Addendum: Gnome Settings is another example of an app that doesn't work. It might be specific to GTK version?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416322
