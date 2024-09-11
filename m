From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Wed, 11 Sep 2024 19:14:12 +0000
Message-ID: <338181.c2344510691@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2344510691
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa could you point me to an example or doc on how to do a proper release note?

Although I do agree with the discussion here, going with `/tmp` on `tmpfs` is probably the way to go. That's the way I'm running my setup currently, with:
```
boot = {
  tmp.useTmpfs = true;
};
systemd.services.nix-daemon = {
  environment.TMPDIR = "/var/tmp";
};
```
and its working swimmingly.

Once I've figured how to do a proper release note I'll make a pull request for the `tmpfs` method, and close this one.
