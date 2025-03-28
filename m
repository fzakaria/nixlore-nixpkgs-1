From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Fri, 28 Mar 2025 11:48:37 +0000
Message-ID: <392992.c2761138376@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2761138376
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have shutdown after each run, I did not clear the data as I didn’t do anything beyond just trying to get an application that does not crash immediately.

`mumble = prev.mumble.override { poco = poco-old.poco; }` with an overlay with the pre-poco-merge Nixpkg version does not solve it either. But using that same pre-poco-merge Nixpkgs overlay with `mumble = poco-old.mumble` does work. I don’t know what that means either.

```console
$ git rev-list --parents -n 1 88461d96f48a2974a92ed2f6ffc3ec486a248174 | awk '{print $2}'
099a565131400cc3ad42b5eff61bf8516f17cd03
```

Just to verify that that `099a565131400cc3ad42b5eff61bf8516f17cd03` is the commit before the merge.
