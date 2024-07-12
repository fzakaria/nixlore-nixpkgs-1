From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope 3.14.23 broken
Date: Fri, 12 Jul 2024 16:07:14 +0000
Message-ID: <326591.c2225895966@nixpkgs.nixlore.dev>
In-Reply-To: <326591@nixpkgs.nixlore.dev>
References: <326591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326591#issuecomment-2225895966
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick test to tryout the previous gamescope version, 3.14.22:

```nix
  gamescope-pkg = pkgs.gamescope.overrideAttrs {
    version = "3.14.22";
    src = pkgs.fetchFromGitHub {
      owner = "ValveSoftware";
      repo = "gamescope";
      rev = "refs/tags/3.14.22";
      fetchSubmodules = true;
      hash = "sha256-/muitEE3LCU6Xnjbpczb/zy2JRvUbBPT5L13T/v3MvE=";
    };
  };
....
  system.packages = [ gamescope-pkg ]
```

Seems like the issue was definitely introduced in 3.14.23.

![image](https://github.com/user-attachments/assets/54507499-b7fb-471a-8e36-e52a2dc6040f)
