From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deprecate pkgs.light?
Date: Mon, 23 Feb 2026 07:54:48 +0000
Message-ID: <354405.c3943203700@nixpkgs.nixlore.dev>
In-Reply-To: <354405@nixpkgs.nixlore.dev>
References: <354405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354405#issuecomment-3943203700
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, just found out there's an acpilight module at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/acpilight.nix, and its udev rules are even more similar to light's ones:
- [light](https://gitlab.com/dpeukert/light/-/blob/2a54078cbe3814105ee4f565f451b1b5947fbde0/90-backlight.rules#L3) and [acpilight](https://gitlab.com/wavexx/acpilight/-/blob/3f9c62553f4c34c5e21439ae52f6a88155dbcc3c/90-backlight.rules#L6) set both display and keyboard LEDs brightness ownership to `video`
- [brightnessctl](https://gitlab.com/wavexx/acpilight/-/blob/3f9c62553f4c34c5e21439ae52f6a88155dbcc3c/90-backlight.rules#L6) sets display ownership to `video` and keyboard LED -- to `input`

upd: and Brightnessctl doesn't need udev rules anymore, so we don't need a module for it
