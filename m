From: "jasonkwh" <jasonkwh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microphone not working on NixOS 24.11
Date: Tue, 17 Dec 2024 22:09:27 +0000
Message-ID: <365577.c2549746379@nixpkgs.nixlore.dev>
In-Reply-To: <365577@nixpkgs.nixlore.dev>
References: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577#issuecomment-2549746379
X-GitHub-Login: jasonkwh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe that's something wrong to the PipeWire for AMD Family 17h/19h HD Audio Controller?
> 
> I'm currently using pipewire with 6.6.64 and I have a `AMD Ryzen 5 5500U on Yoga 6 13ALC6` and my built-in microphone is working.
> 
> This sounds like an unfortunate kernel regression with your specific hardware if 6.6.63 has your microphone working.
> 
> ```
>   hardware.pulseaudio.enable = false;
>   security.rtkit.enable = true;
>   services.pipewire = {
>     enable = true;
>     alsa.enable = true;
>     alsa.support32Bit = true;
>     pulse.enable = true;
>   };
> ```
> 
> Per 24.11 release notes:
> 
> > * The default sound server for most graphical sessions has been switched from PulseAudio to PipeWire.
> 
> Also this is not required to be set separately on NixOS if a graphical desktop is enabled such as GNOME and KDE. Try removing this and rebuild to see if it changes anything.
> 
> Otherwise, it would be helpful to inspect what `pavucontrol` shows under input devices. For example this is what it looks like on my machine.
> 
> ![image](https://private-user-images.githubusercontent.com/190049873/396596925-974b85dd-ec69-4d37-bb01-a3ea1d90b11c.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzQ0NzMwOTgsIm5iZiI6MTczNDQ3Mjc5OCwicGF0aCI6Ii8xOTAwNDk4NzMvMzk2NTk2OTI1LTk3NGI4NWRkLWVjNjktNGQzNy1iYjAxLWEzZWExZDkwYjExYy5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjQxMjE3JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI0MTIxN1QyMTU5NThaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT02ZDdlMDI2MGExZDIyYWIwZmFlNGI3NjA5Njg5NmM4NDgzMDYzNjk1MWUzN2NjMzY1NDM0YTAwYmI5NDY0Nzk4JlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.3tHUnMO6lxAi9aCJe2meeD_FneyyU91lKzeVNg5Uj5k)

Thanks for the advice. I removed the code snippet, did the `nix flake update` and then rebuild, same thing happens for 6.6.66 kernel.

Btw I also did a fresh install yesterday afternoon and same things happened.
