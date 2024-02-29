From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: robotframework-browserlibrary
Date: Thu, 29 Feb 2024 16:20:09 +0000
Message-ID: <292321.c1971489491@nixpkgs.nixlore.dev>
In-Reply-To: <292321@nixpkgs.nixlore.dev>
References: <292321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292321#issuecomment-1971489491
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried packaging this myself, but didn't get it working: https://gist.github.com/ptman/da9c1fcb5d3406bda0211bbc48c336b5

wrapt is too old on 23.11, you could try against nixpkgs unstable instead. But another issue you'll get is that the project depends on hardcoded versions of protobuf and grpcio: https://github.com/MarketSquare/robotframework-browser/blob/6415dc79623228495f7120a17960b9994e1f6c63/Browser/requirements.txt#L1

You'd have to pass those exact versions, or patch this out, or see with upstream if they could remove that from setup.py and hardcode it only in their build instead. (Could be there's another reason for the hardcoding though.)

To really manage things through nix, you'd have to also handle whatever is happening in their `rfbrowser init` script (installing the nodejs dependencies and pulling browsers I believe), and replace it with nix dependencies instead. That will probably be tricky to do.
