From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interface for optional unfree dependencies
Date: Tue, 21 Mar 2023 22:49:24 +0000
Message-ID: <295032.c1988792951@nixpkgs.nixlore.dev>
In-Reply-To: <295032@nixpkgs.nixlore.dev>
References: <295032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295032#issuecomment-1988792951
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let's talk about UX first and then about implementation detail

my suggestion is that there should be an option to change the default of `allowUnfree` for **all packages** (that have that option) at once, similar to how `hardware.enableAllFirmware` does it for firmware. `nixpkgs.config.allowUnfree` might have a different purpose (just allowing it, but not actually enabling), so we need a new option for that

With that people that have no problem with unfree software can enable this one checkbox in the nixos installer and get all the unfree stuff we have to offer. There could also be a second checkbox to "Use optional unfree dependencies" with a warning about the local rebuilds and a link to instructions how to enable it per package otherwise.

![Screenshot from 2023-03-21 23-28-47](https://user-images.githubusercontent.com/91113/226756508-48c84cfe-83da-4a2f-9527-d849b9a73e9b.png)

That would be aligned with a goal to empower the user to use their computer as they want, but conflicts with a goal to push free software (by making it hard to use unfree stuff).
