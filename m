From: "PlushIrony" <PlushIrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Fri, 08 Aug 2025 21:33:30 +0000
Message-ID: <351647.c3169360159@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-3169360159
X-GitHub-Login: PlushIrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I have pretty comprehensively tested everything and so here are the issues I have found. I will include my opinion on how important of an issue this is and my (amateur) take on whether this problem is due to packaging, the upstream application itself, or any other external factors.

Tested on: NixOS Hyprland (wayland) - Artist Pro (Gen2) - driver version 4.07

- The pen pressure testing area does not show the actual pressure being drawn.
- This is inconvenient because it makes it harder to find exact pressure balance that works for you however it is ultimately minor because you can just test it in an art program like krita and adjust from there.
- I think this is an issue with the program itself (probably wayland) because I remember this exact problem being on the AUR package. ***TLDR: wayland bug***
---
- Various bugs with mouse mode, work area, and calibration.
- This is mainly just annoying as it requires various configuration in the window manager to resolve but once done is fully resolved.
- This is almost certainly an issue with hyprland because the solution comes from configuring hyprland and futhermore these bugs were not exhibited on Plasma 6 (wayland). ***TLDR: hyprland bug***
---
- Prompts appear with the same properties as a normal window would, this include stealing focus, not anchoring themselves, etc.
- This is not a big deal as you can just disable prompts or you can setup window-rules to make them function in a desired way.
- This (once again) is almost certainly an issue with hyprland as these bugs were not exhibited on Plasma 6 (wayland). ***TLDR: hyprland bug***
---
- When the shortcut remote's wheel is set to rotate it can only rotate in one direction.
- Of the issue I have found this is probably the least notable issue but it is masquerading as the most notable issue. It appears to be a genuine inconvenience as you seemingly do not have full access to the ability to rotate but as it turns out it is just that the rotate keys are misbound by default. You can just rebind them to functioning keys by replacing the rotate input with a custom input that uses the correct inputs. (I hate that I used the word input three times in a span of ten words)
- I can't say for sure but I find it very hard to imagine that this issue is caused by anything other then something being incorrectly set in the program itself. ***TLDR: driver bug***

All in all, pretty good. Very few problems and the ones I found were either easy to work around or caused by my specific setup (\*cough\* \*cough\*, hyprland). So, as far as I can tell with my setup, their are no issue with the v4 package.
