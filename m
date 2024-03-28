From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Battery drains quickly in s2idle sleep mode
Date: Thu, 28 Mar 2024 09:45:19 +0000
Message-ID: <299464.c2024788926@nixpkgs.nixlore.dev>
In-Reply-To: <299464@nixpkgs.nixlore.dev>
References: <299464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299464#issuecomment-2024788926
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, seems like the above also has sleep issue, so maybe 23-11 is also affected by the bug. I tried instead:
```
          systemd.package = pkgs.systemd.overrideAttrs (finalAttrs: previousAttrs: {
              version = "255.4";
              src = pkgs.fetchFromGitHub {
                owner = "systemd";
                repo = "systemd-stable";
                rev = "v255.4";
                hash = "sha256-P1mKq+ythrv8MU7y2CuNtEx6qCDacugzfsPRZL+NPys=";
              };
            });
```
and so far I was able to go to sleep mode twice without losing any battery… so it might work!
