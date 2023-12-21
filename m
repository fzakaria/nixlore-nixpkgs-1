From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Thu, 21 Dec 2023 14:30:39 +0000
Message-ID: <275384.c1866370484@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1866370484
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binding my current `xauth` file into the FHS lets it load with X11 - - trying to figure out how to predictably know what the name will be or find another way to ensure this is available inside the environment.

In `fhsenv.nix`:
```
  extraBwrapArgs = [
    "--bind-try /tmp/dumps /tmp/dumps"
    "--bind-try /tmp/xauth_AeHaYj /tmp/xauth_AeHaYj" # addition
  ] ++ args.extraBwrapArgs or [];
```
