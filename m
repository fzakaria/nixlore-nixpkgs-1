From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xwayland-satellite broken on master
Date: Sun, 03 Nov 2024 01:29:04 +0000
Message-ID: <352725.c2453252559@nixpkgs.nixlore.dev>
In-Reply-To: <352725@nixpkgs.nixlore.dev>
References: <352725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352725#issuecomment-2453252559
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so this is most definitely not an issue with Xwayland, but rather with upgrading mesa.

After writing my previous comment, i noticed that the reason my bisects were failing were always because `rust-cbindgen` was broken. So i wrote a script that checks `xwayland-satellite` after applying [this patch](https://github.com/NixOS/nixpkgs/commit/89798d91509343438392208b97ce1f913d9a6fd6.patch), and that led me to https://github.com/NixOS/nixpkgs/commit/09de22541f3c2c8389362de4fea2cca72953c3f0, which i discovered nearly 30 hours ago now.

Here's the bisect script i used.
```fish
#!/usr/bin/env fish

git apply cbindgen.patch
nom build .#xwayland-satellite
git reset --hard

if test $status -ne 0
    exit 125 # skip
end

./result/bin/xwayland-satellite 2> log &

sleep 5

kill $last_pid

pkill -9 Xwayland


bat log | rg "Connected to Xwayland"
```
- https://github.com/NixOS/nixpkgs/pull/349114

The reason the same backported changes didn't break `nixos-24.05` is because that branch doesn't update mesa.

I also noticed that my system is on `24.2.4`, which is equal to the old version (working xwayland-satellite) and lower than the new version (broken xwayland-satellite). See attached image:

![image](https://github.com/user-attachments/assets/5fd261ed-9e9d-4f8e-8c52-68a1dc5c70e8)

As such, i figured "oh, is it just because the package is newer than my system? what if i build with `mesa 24.2.5`?".

Turns out, a lot of things depend on mesa, and [my computer didn't like that rebuild very much](https://gaysex.cloud/notes/a02s0mmrn7mk00n8). That rebuild exceeded 100 GB memory usage the first time i tried, and when i limited the amount of jobs to hopefully reduce memory usage, it did run for longer before locking up. In fact, it still hasn't locked up, but [electron has been building for more than 24 hours](https://gaysex.cloud/notes/a04gduugn7mk012q). I think maybe this build isn't going to finish anytime soon, if ever, so i actually have absolutely no idea if upgrading mesa on my system would break it. Since i'm impatient, i'm just gonna stop waiting for it, and report my findings so far, without testing for a system with a matching mesa version.

That leaves me with the disappointing result: i'm not sure if this is just a "mesa version mismatch" thing, or the more interesting "this mesa version is actually bad".
