From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Wed, 17 Jan 2024 16:45:40 +0000
Message-ID: <278969.c1896198610@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1896198610
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge do you know if a runtime supports fully fledged CDI, whether nvidia-container-runtime is still required instead of running runc/crun directly?

One problem setting LD_LIBRARY_PATH is that we cannot augment this envvar with CDI, only set/replace it:

```
    {
      "name": "0",
      "containerEdits": {
        "env": [
          "LD_LIBRARY_PATH=/nix/store/l543ki4i4z56gc9gx5p4qzna2m24aywr-nvidia-x11-545.29.06-6.1.72/lib:$LD_LIBRARY_PATH"
        ],
        "deviceNodes": [
          {
            "path": "/dev/nvidia1"
    ...
```

This ^ is not working, and is not meant to work (confirmed on CNCF Slack on tag-runtime). The pattern "export VAR=/something/else:$VAR" is not going to fly on `containerEdits.env[]`.

We probably want to track the migration to CDI and nvidia-docker deprecation and removal on some specific issue (so I stop spamming this PR :P). I don't see an issue open for that, do you have any thoughts on that @SomeoneSerge @aaronmondal?
