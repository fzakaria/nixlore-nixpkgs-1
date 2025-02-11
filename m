From: "gmodena" <gmodena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running flatpak applications on NixOS crashes with segmentation fault
Date: Tue, 11 Feb 2025 12:40:15 +0000
Message-ID: <365726.c2650707208@nixpkgs.nixlore.dev>
In-Reply-To: <365726@nixpkgs.nixlore.dev>
References: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726#issuecomment-2650707208
X-GitHub-Login: gmodena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokeks @shyuen are you both running nixos unstable? What version of nix and flatpak are you running?
I tried to repro with 24.11, but no luck (my flatpak does not segfault). 

Could you share the output of `strace` right before the segfault happens? You can grab it with something along the lines of:
```
env -i PATH="$PATH" strace flatpak run --command=sh --devel com.github.tchx84.Flatseal
```
