From: "ThoFrank" <ThoFrank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: FAILED tests/test_test_fixtures.py
Date: Tue, 15 Apr 2025 19:50:33 +0000
Message-ID: <394862.c2807323525@nixpkgs.nixlore.dev>
In-Reply-To: <394862@nixpkgs.nixlore.dev>
References: <394862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394862#issuecomment-2807323525
X-GitHub-Login: ThoFrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@soulwhisper I ran into the same issue. It's possible to disable the test like this:

```
  services.home-assistant = {
    enable = true;
    package = pkgs.home-assistant.overrideAttrs (old: {
      disabledTestPaths = old.disabledTestPaths ++ ["tests/test_test_fixtures.py"];
    });
  };

```

I didn't look into it more. So no guarantees that this is actually a good idea.
