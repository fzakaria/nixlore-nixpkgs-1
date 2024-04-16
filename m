From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron: Add libnotify, pipewire, and several other runtime dependencies to RPATH; fixes desktop notifications and screenshare
Date: Tue, 16 Apr 2024 08:19:20 +0000
Message-ID: <303590.c2058514155@nixpkgs.nixlore.dev>
In-Reply-To: <303590@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590#issuecomment-2058514155
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving this here in case it's helpful for the future reader. According to this [stackoverflow](https://stackoverflow.com/questions/34361327/is-there-a-reliable-way-to-know-what-libraries-could-be-dlopened-in-an-elf-bin?rq=3), `strings` can also be used to find needed dependencies that are loaded via `dlopen(3)`.

```
❯ strings /nix/store/2glr7zkcs1nmxyrwia3a51vk42d1v13y-electron-unwrapped-29.2.0/libexec/electron/electron | grep -i -E '(libpulse|libsecret.*|libnotify|libpipewire.*|libspeechd)(\.so\.)'
libnotify.so.5
libnotify.so.4
libspeechd.so.2
libnotify.so.1
libpulse.so.0
libsecret-1.so.0
Could not load libsecret-1.so.0:
libpipewire-0.3.so.0
libpulse.so.0
```
