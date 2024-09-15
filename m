From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: 4169 -> 4180, sublime4-dev: 4175 -> 4178
Date: Sun, 15 Sep 2024 10:07:55 +0000
Message-ID: <342020.c2351511085@nixpkgs.nixlore.dev>
In-Reply-To: <342020@nixpkgs.nixlore.dev>
References: <342020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342020#issuecomment-2351511085
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried on 75594987c955031e014a9b04bb0997f16bf5b6c5 with
```sh
export NIXPKGS_ALLOW_UNFREE=1
export NIXPKGS_ALLOW_INSECURE=1
nix run github:NixOS/nixpkgs/75594987c955031e014a9b04bb0997f16bf5b6c5#sublime4 --impure
```
got
```
error: unable to execute '/nix/store/8wgpjmwd4sp3a0k4ypkgh248cr6hv4nv-sublimetext4-4180/bin/sublimetext4': No such file or directory
```
I first thought that binary has been renamed
```sh
$ eza -l /nix/store/8wgpjmwd4sp3a0k4ypkgh248cr6hv4nv-sublimetext4-4180/bin
lrwxrwxrwx   - root  1 Jan  1970 subl -> sublime_text
lrwxrwxrwx   - root  1 Jan  1970 sublime -> sublime_text
lrwxrwxrwx   - root  1 Jan  1970 sublime4 -> sublime_text
.r-xr-xr-x 164 root  1 Jan  1970 sublime_text
```
but on current version /bin has the same files. Probably I should specify binary in `nix run`, but I don't know how
