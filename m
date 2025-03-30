From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Sun, 30 Mar 2025 19:03:09 +0000
Message-ID: <393113.c2764700167@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2764700167
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @afh I just tried the latest commit in https://github.com/NixOS/nixpkgs/pull/332358 and it unfortunately still seem to segfault.

```
# After pulling down your branch
nixpkgs on  master 
❯   NIXPKGS_ALLOW_UNFREE=1 nix-build -A vcv-rack 
/nix/store/nya8rfsmwvz2120i8jhsi0aabnf0fxkn-vcv-rack-2.6.0

nixpkgs on  master 
❯ /nix/store/nya8rfsmwvz2120i8jhsi0aabnf0fxkn-vcv-rack-2.6.0/bin/Rack -u /tmp/vcv-test             
Could not open log at /tmp/vcv-test/log.txt
zsh: segmentation fault (core dumped)  /nix/store/nya8rfsmwvz2120i8jhsi0aabnf0fxkn-vcv-rack-2.6.0/bin/Rack -u 
```

Here's a gist with the output of both 2.6.3 and 2.5.1 (for reference)
https://gist.github.com/husjon/feb15961750f184668f71b01405cdf59

What I do see in 2.6.0 is `GLFW error 65550: X11: Platform not initialized`.
I am currently on Wayland but I do have XWayland.

Please do let me know if you want me to test anything else.
