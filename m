From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Thu, 16 Jan 2025 20:33:54 +0000
Message-ID: <373539.c2596838466@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2596838466
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are welcome!
> 
> To Document this issue: Can you execute `WAYLAND_DEBUG=1 jellyfinmediaplayer |& grep set_app_id` and paste its output here? (using the upstream version, not the PR one)

On NixOS 24.11 at commit e24b4c09e963677b1beea49d411cd315a024ad3a, with GNOME (Wayland) desktop:

```
$ WAYLAND_DEBUG=1 jellyfinmediaplayer |& grep set_app_id
(no output)
```

> Question regarding this PR: You substitute the entry of the `.desktop` file on linux and darwin. Does the file exist in darwin's $out directory? Does MacOS use `.desktop` files?

Oops! I think not. Will fix.
 
> General Note: I'm not sure if using substituteInPlace here is the best approach. Personally I'd go for reverting the (presumably breaking) PR and adding this as a patch.

* Do you mean to create the revert patch locally and copy it into nixpkgs? That I find more expensive for little added value for this one-line change. `substituteInPlace --replace-fail` fails loudly when it doesn't match, so I don't really see any benefit in using real patches.
* Or do you mean to fetchpatch the upstream PR? I guess I can, but I'm worried about a commit reference in an unmerged PR going stale.
* Maybe there's a way to reverse-apply a patch directly? But I don't know how. (`patch --reverse`?)
