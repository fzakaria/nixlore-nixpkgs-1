From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: XnViewMP Image and Video management
Date: Tue, 19 Nov 2024 16:08:45 +0000
Message-ID: <339634.c2486138553@nixpkgs.nixlore.dev>
In-Reply-To: <339634@nixpkgs.nixlore.dev>
References: <339634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339634#issuecomment-2486138553
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [There's a similar issue](https://github.com/NixOS/nixpkgs/issues/277560) that's made some progress with a module

That was for the AppImage version.

I was able to build the Linux-x64 binary, by using `Autopatchelfhook`. I'm not sure if this was the right method, but it worked.

The application runs, but some of the dependencies are missing causing the build to fail.

Most features work. Except on my system, the application will crash (segmentation fault), when a video is played in the internal player. So I set videos to open in their 'associated application', via `Settings > File list > custom filter > Open with`.

Here is the nix derivation I am using. https://gist.github.com/Neuro-NX/9243b190824f9a04dd72bc483f66dc2e

This is the error I suspect is leading to my crash. I am using nvidia graphics drivers.

```bash
failed to load libva.so.2, try libva.so.1
failed to load libva.so.1
failed to load libvdpau.so.1
```

You can obtain more verbose output, with `[Start] debug=2` in `.config/xnviewmp/xnview.ini`.
