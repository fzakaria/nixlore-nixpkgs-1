From: "colexbruhn" <colexbruhn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libuv
Date: Mon, 09 Sep 2024 03:32:45 +0000
Message-ID: <338114.c2337042999@nixpkgs.nixlore.dev>
In-Reply-To: <338114@nixpkgs.nixlore.dev>
References: <338114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338114#issuecomment-2337042999
X-GitHub-Login: colexbruhn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone looking for a workaround until the pr is merged:
```nix
final: prev: {
  libuv = prev.libuv.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      sed '/fs_utime_round/d' -i test/test-list.h
    '';
  });
}
````
You might need to use a package override though
