From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeromq: enable curve support
Date: Sun, 01 Sep 2024 20:19:27 +0000
Message-ID: <338064.c2323484882@nixpkgs.nixlore.dev>
In-Reply-To: <338064@nixpkgs.nixlore.dev>
References: <338064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338064#issuecomment-2323484882
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g.

```
  passthru.tests = {
    inherit
      azmq
      cppzmq
      czmq
      zmqpp
    ;
    ffmpeg = ffmpeg.override { withZmq = true; };
    pyzmq = python3.pkgs.pyzmq;
  };
```

And when adding the necessary arguments to the top of the file I tend to comment them `# for passthru.tests` to make it clear there isn't some weird recursive dependency stuff going on.
